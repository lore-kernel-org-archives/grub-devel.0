Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KMI3H-0003W1-Nr
	for mharc-grub-devel@gnu.org; Fri, 25 Jul 2008 03:49:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KMI3F-0003Vd-MA
	for grub-devel@gnu.org; Fri, 25 Jul 2008 03:49:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KMI3E-0003VB-45
	for grub-devel@gnu.org; Fri, 25 Jul 2008 03:49:21 -0400
Received: from [199.232.76.173] (port=42773 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KMI3D-0003V8-VF
	for grub-devel@gnu.org; Fri, 25 Jul 2008 03:49:19 -0400
Received: from venus.a1a-server.de ([80.190.209.162]:55203)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <mh166@webdev-solutions.de>) id 1KMI3D-0007u6-J0
	for grub-devel@gnu.org; Fri, 25 Jul 2008 03:49:19 -0400
Received: from localhost (localhost [127.0.0.1])
	by venus.a1a-server.de (Postfix) with ESMTP id 549403C42E
	for <grub-devel@gnu.org>; Fri, 25 Jul 2008 09:49:15 +0200 (CEST)
X-Virus-Scanned: Debian amavisd-new at venus.a1a-server.de
Received: from venus.a1a-server.de ([127.0.0.1])
	by localhost (venus.a1a-server.de [127.0.0.1]) (amavisd-new, port 10024)
	with LMTP id Cj+Kn55et0xV for <grub-devel@gnu.org>;
	Fri, 25 Jul 2008 09:49:04 +0200 (CEST)
Received: from roundcube.web.aditsystems.de (localhost [127.0.0.1])
	by venus.a1a-server.de (Postfix) with ESMTPA id 84ABC3C42D
	for <grub-devel@gnu.org>; Fri, 25 Jul 2008 09:49:04 +0200 (CEST)
X-DKIM: Sendmail DKIM Filter v2.3.2 venus.a1a-server.de 84ABC3C42D
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=a1a-server.de;
	s=venus; t=1216972144; bh=/WlHgk4cHYhiIwCIbbnQh5aQ7fijPcomHaFUyiEET
	Ww=; h=MIME-Version:Date:From:To:Subject:In-Reply-To:References:
	Message-ID:X-Sender:User-Agent:Content-Type:
	Content-Transfer-Encoding; b=TWJmzeTUU13oEDO1/8Pq1MFjDwAEWJ+9hpxRz
	E9zFRORn5KNfKyvRiCsduGRpS6xXbdVpDMTiyCbfa+fYVtl7hGr7Yf8HLPLemEMnUA+
	YdrcWbizw2FpgqBMTiR41uBZpJs3iqC7yroxL62MWcTyJXN+OGi+VApRQ2yKEXSU9Hg
	=
MIME-Version: 1.0
Date: Fri, 25 Jul 2008 09:49:04 +0200
From: Markus Halm <mh166@webdev-solutions.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <ca0f59980807250028r1a1f7632ka14f3a21481092f2@mail.gmail.com>
References: <ca0f59980807250028r1a1f7632ka14f3a21481092f2@mail.gmail.com>
Message-ID: <add07c051ff6389158a199e0d0088382@ip6-localhost>
X-Sender: mh166@webdev-solutions.de
Received: from 192.166.53.200 [192.166.53.200] with HTTP/1.1 (POST); Fri, 25
	Jul 2008 09:49:04 +0200
User-Agent: RoundCube Webmail/0.1b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Ignore case when opening files in FAT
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
X-List-Received-Date: Fri, 25 Jul 2008 07:49:22 -0000

Hi,

> +#define GRUB_FAT_MAXPATH	260
I may be wrong, but AFAIK FAT only supports a length of 255 chars for
filenames, including the path. So this should be set to 255 instead of 26=
0.
Or did I miss something?

---
Markus



