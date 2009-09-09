Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MlNfg-0006YP-Kk
	for mharc-grub-devel@gnu.org; Wed, 09 Sep 2009 09:57:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MlNfd-0006SN-H6
	for grub-devel@gnu.org; Wed, 09 Sep 2009 09:57:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MlNfY-0006KI-NT
	for grub-devel@gnu.org; Wed, 09 Sep 2009 09:57:13 -0400
Received: from [199.232.76.173] (port=38205 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MlNfY-0006K2-H6
	for grub-devel@gnu.org; Wed, 09 Sep 2009 09:57:08 -0400
Received: from moutng.kundenserver.de ([212.227.17.8]:64212)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MlNfX-0000Wa-SW
	for grub-devel@gnu.org; Wed, 09 Sep 2009 09:57:08 -0400
Received: from [85.180.42.84] (e180042084.adsl.alicedsl.de [85.180.42.84])
	by mrelayeu.kundenserver.de (node=mrbap2) with ESMTP (Nemesis)
	id 0MKt72-1MlNfT3K5L-000Cjv; Wed, 09 Sep 2009 15:57:04 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain
Date: Wed, 09 Sep 2009 15:57:02 +0200
Message-Id: <1252504622.2998.14.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.91 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1+2MSI/oI4d9o4X3oWCL7opZkhmUopFcq4VIqb
	bRojB8z/ItXwv2ikulahEUAjTqsD+qo9sGomn9XFaZeB5NSgzA
	D5tx13pEXnfyATEV5HNAYRlZPG5uG9c
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: install-sh and docs/mdate-sh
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
X-List-Received-Date: Wed, 09 Sep 2009 13:57:14 -0000

Is there any reason why we have install-sh and docs/mdate-sh?
We don't use them anywhere and they're shipped with automake, which
Okuji doestn't like anyway IIRC

-- 
Felix Zielcke
Proud Debian Maintainer



