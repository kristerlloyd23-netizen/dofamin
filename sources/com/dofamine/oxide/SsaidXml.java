package com.dofamine.oxide;

import java.io.IOException;
import java.io.StringReader;
import java.io.StringWriter;
import java.util.Locale;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.transform.Transformer;
import javax.xml.transform.TransformerFactory;
import javax.xml.transform.dom.DOMSource;
import javax.xml.transform.stream.StreamResult;
import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.NodeList;
import org.xml.sax.InputSource;

/* JADX INFO: loaded from: classes3.dex */
final class SsaidXml {
    static final String GAME = "com.catsbit.oxidesurvivalisland";

    SsaidXml() {
    }

    static String change(String str, String str2) throws Exception {
        if (str2 == null || !str2.matches("[0-9a-f]{16}")) {
            throw new IOException("Некорректный новый Android ID");
        }
        if (str != null && str.length() <= 4194304) {
            if (str.indexOf(0) < 0) {
                String upperCase = str.toUpperCase(Locale.ROOT);
                if (upperCase.contains("<!DOCTYPE") || upperCase.contains("<!ENTITY")) {
                    throw new IOException("DTD в SSAID запрещён");
                }
                DocumentBuilderFactory documentBuilderFactoryNewInstance = DocumentBuilderFactory.newInstance();
                documentBuilderFactoryNewInstance.setExpandEntityReferences(false);
                Document document = documentBuilderFactoryNewInstance.newDocumentBuilder().parse(new InputSource(new StringReader(str)));
                if (document.getDoctype() != null || document.getDocumentElement() == null || !"settings".equals(document.getDocumentElement().getTagName())) {
                    throw new IOException("Неожиданный формат SSAID");
                }
                NodeList elementsByTagName = document.getElementsByTagName("setting");
                Element element = null;
                for (int i = 0; i < elementsByTagName.getLength(); i++) {
                    Element element2 = (Element) elementsByTagName.item(i);
                    if (GAME.equals(element2.getAttribute("package"))) {
                        if (element != null) {
                            throw new IOException("Найдено несколько ID Oxide; изменение отменено");
                        }
                        element = element2;
                    }
                }
                if (element == null) {
                    throw new IOException("Android ID для Oxide не найден");
                }
                if (!element.getAttribute("value").matches("[0-9a-fA-F]{16}")) {
                    throw new IOException("Неожиданный Android ID Oxide");
                }
                if (element.getAttribute("value").equalsIgnoreCase(str2)) {
                    throw new IOException("Новый ID совпал со старым");
                }
                element.setAttribute("value", str2);
                Transformer transformerNewTransformer = TransformerFactory.newInstance().newTransformer();
                transformerNewTransformer.setOutputProperty("encoding", "UTF-8");
                StringWriter stringWriter = new StringWriter();
                transformerNewTransformer.transform(new DOMSource(document), new StreamResult(stringWriter));
                return stringWriter.toString();
            }
        }
        throw new IOException("Некорректный файл SSAID");
    }
}
