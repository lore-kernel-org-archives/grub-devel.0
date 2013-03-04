Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UCMlw-0006pN-Uv
	for mharc-grub-devel@gnu.org; Sun, 03 Mar 2013 23:13:08 -0500
Received: from eggs.gnu.org ([208.118.235.92]:36921)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nickolai.zeldovich@gmail.com>) id 1UCMlp-0006nK-KE
	for grub-devel@gnu.org; Sun, 03 Mar 2013 23:13:07 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nickolai.zeldovich@gmail.com>) id 1UCMld-0000jg-Ep
	for grub-devel@gnu.org; Sun, 03 Mar 2013 23:13:01 -0500
Received: from mail-qe0-f53.google.com ([209.85.128.53]:54943)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nickolai.zeldovich@gmail.com>) id 1UCMld-0000jc-2k
	for grub-devel@gnu.org; Sun, 03 Mar 2013 23:12:49 -0500
Received: by mail-qe0-f53.google.com with SMTP id cz11so3560365qeb.40
	for <grub-devel@gnu.org>; Sun, 03 Mar 2013 20:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:sender:date:from:x-x-sender:to:cc:subject:message-id
	:user-agent:mime-version:content-type;
	bh=jAquQbR7pq0TI2CXjYWu4Pv8nWURk6bHMfK1aFaXvmo=;
	b=s22rUrq8J948jRweU/tOAo/vrp7ad3zVBDTz8nGLkoBn5yBFzF7W5g7p3SNEMeUyEk
	ZSPGw03XKCDBah7oJqUS6daAkmfCJ5NiFU1lAuOAVSAZGeFFXQCglMwYutJ2XemeYWKo
	JoJ89cRvnIL3pBJFobMl450s4KtfLyX4Nm5ssy71sWbZ+l2u/A4Nk122USGc0OqcgELO
	ymEE+IKYWVzyJ8nbcdeX+B9MyEmu/PqLJzB8XlWQH7AO/OJX5rpdhjBh1sabsURDsbah
	q12yo/Mqx5PkpQyn5Qnw2VKc/bi3H+TQ/ucVp1QnoAC6Kk4SGIxZL18h0Pw9TDwp0b4j
	hFSg==
X-Received: by 10.49.62.39 with SMTP id v7mr31874142qer.15.1362370368868;
	Sun, 03 Mar 2013 20:12:48 -0800 (PST)
Received: from sahara (c-71-232-26-90.hsd1.ma.comcast.net. [71.232.26.90])
	by mx.google.com with ESMTPS id gu10sm16296797qab.9.2013.03.03.20.12.47
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 03 Mar 2013 20:12:48 -0800 (PST)
Sender: Nickolai Zeldovich <nickolai.zeldovich@gmail.com>
Date: Sun, 3 Mar 2013 23:13:21 -0500 (EST)
From: Nickolai Zeldovich <nickolai@csail.mit.edu>
X-X-Sender: nickolai@localhost6.localdomain6
To: grub-devel@gnu.org
Subject: [PATCH] fix null pointer check in grub_acpi_create_ebda
Message-ID: <alpine.DEB.2.02.1303032308040.25050@localhost6.localdomain6>
User-Agent: Alpine 2.02 (DEB 1266 2009-07-14)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; format=flowed; charset=US-ASCII
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.128.53
Cc: nickolai@csail.mit.edu
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 04 Mar 2013 04:13:07 -0000

The current code in grub_acpi_create_ebda() first computes the ebda 
pointer, then dereferences it, and then checks whether the ebda pointer 
was null.  Several compilers (including gcc) will eliminate null pointer 
checks after the pointer has been dereferenced, on the assumption that 
the pointer could not be null, since it has already been dereferenced. 
The patch below ensures that ebda is dereferenced only if it is non-null.

Nickolai.

---

--- grub-core/commands/acpi.c	2013-01-15 12:02:35 +0000
+++ grub-core/commands/acpi.c	2013-03-04 04:00:58 +0000
@@ -171,7 +171,7 @@
    struct grub_acpi_create_ebda_ctx ctx = {
      .highestlow = 0
    };
-  int ebda_kb_len;
+  int ebda_kb_len = 0;
    int mmapregion = 0;
    grub_uint8_t *ebda, *v1inebda = 0, *v2inebda = 0;
    grub_uint8_t *targetebda, *target;
@@ -179,8 +179,9 @@
    struct grub_acpi_rsdp_v20 *v2;

    ebda = (grub_uint8_t *) (grub_addr_t) ((*((grub_uint16_t *)0x40e)) << 4);
-  ebda_kb_len = *(grub_uint16_t *) ebda;
-  if (! ebda || ebda_kb_len > 16)
+  if (ebda)
+    ebda_kb_len = *(grub_uint16_t *) ebda;
+  if (ebda_kb_len > 16)
      ebda_kb_len = 0;
    ctx.ebda_len = (ebda_kb_len + 1) << 10;



