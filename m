Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C71q7-0002dW-Vy
	for mharc-grub-devel@gnu.org; Mon, 13 Sep 2004 21:10:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C71q6-0002dM-F5
	for grub-devel@gnu.org; Mon, 13 Sep 2004 21:10:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C71q2-0002dA-P8
	for grub-devel@gnu.org; Mon, 13 Sep 2004 21:10:34 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C71q2-0002d7-M3
	for grub-devel@gnu.org; Mon, 13 Sep 2004 21:10:30 -0400
Received: from [207.217.120.228] (helo=mynah.mail.pas.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C71kH-0003ND-DY
	for grub-devel@gnu.org; Mon, 13 Sep 2004 21:04:33 -0400
Received: from bi01p1.co.us.ibm.com ([32.97.110.142] helo=[10.0.0.2])
	by mynah.mail.pas.earthlink.net with asmtp (Exim 4.34)
	id 1C71kG-00029Q-VW
	for grub-devel@gnu.org; Mon, 13 Sep 2004 18:04:33 -0700
Mime-Version: 1.0 (Apple Message framework v619)
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-Id: <092956E4-05EA-11D9-8F77-000A95A0560C@penguinppc.org>
Content-Type: multipart/mixed; boundary=Apple-Mail-18-852554895
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Mon, 13 Sep 2004 20:04:31 -0500
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec797848f4669b406b5ee190331d0e382bbc350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 32.97.110.142
Subject: [ppc patch] correct get_property prototype
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 14 Sep 2004 01:10:34 -0000


--Apple-Mail-18-852554895
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=US-ASCII;
	format=flowed

Adjust a parameter type to be a bit more accurate. It won't cause 
compile changes, but knowing the proper/expected type would have saved 
me some debugging time when I was passing in the wrong value.

2004-09-13	Hollis Blanchard	<hollis@penguinppc.org>

	* boot/powerpc/ieee1275/ieee1275.c (grub_ieee1275_get_property): 
change "int
	handle" to "grub_ieee1275_phandle_t handle"
	* include/grub/powerpc/ieee1275/ieee1275.h 
(grub_ieee1275_get_property): Likewise.

-Hollis

--Apple-Mail-18-852554895
Content-Transfer-Encoding: 7bit
Content-Type: application/octet-stream; x-unix-mode=0644;
	name="02-ppc-get_property.diff"
Content-Disposition: attachment;
	filename=02-ppc-get_property.diff

Index: boot/powerpc/ieee1275/ieee1275.c
===================================================================
RCS file: /cvsroot/grub/grub2/boot/powerpc/ieee1275/ieee1275.c,v
retrieving revision 1.3
diff -u -r1.3 ieee1275.c
--- boot/powerpc/ieee1275/ieee1275.c	27 Jul 2004 17:47:37 -0000	1.3
+++ boot/powerpc/ieee1275/ieee1275.c	14 Sep 2004 00:23:40 -0000
@@ -75,7 +75,8 @@
 }
 
 int
-grub_ieee1275_get_property (int handle, const char *property, void *buf,
+grub_ieee1275_get_property (grub_ieee1275_phandle_t handle,
+			    const char *property, void *buf,
 			    grub_size_t size, grub_size_t *actual)
 {
   struct get_property_args {
Index: include/grub/powerpc/ieee1275/ieee1275.h
===================================================================
RCS file: /cvsroot/grub/grub2/include/grub/powerpc/ieee1275/ieee1275.h,v
retrieving revision 1.3
diff -u -r1.3 ieee1275.h
--- include/grub/powerpc/ieee1275/ieee1275.h	27 Jul 2004 17:47:37 -0000	1.3
+++ include/grub/powerpc/ieee1275/ieee1275.h	14 Sep 2004 00:23:40 -0000
@@ -49,8 +49,9 @@
 uint32_t EXPORT_FUNC(grub_ieee1275_decode_int_4) (unsigned char *p);
 int EXPORT_FUNC(grub_ieee1275_finddevice) (char *name,
 					   grub_ieee1275_phandle_t *phandlep);
-int EXPORT_FUNC(grub_ieee1275_get_property) (int handle, const char *property,
-					     void *buf, grub_size_t size,
+int EXPORT_FUNC(grub_ieee1275_get_property) (grub_ieee1275_phandle_t handle,
+					     const char *property, void *buf,
+					     grub_size_t size,
 					     grub_size_t *actual);
 int EXPORT_FUNC(grub_ieee1275_next_property) (int handle, char *prev_prop,
 					      char *prop, int *flags);

--Apple-Mail-18-852554895--



