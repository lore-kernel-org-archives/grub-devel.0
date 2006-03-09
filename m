Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FHIzX-00015z-GL
	for mharc-grub-devel@gnu.org; Thu, 09 Mar 2006 06:07:35 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FHIzR-00010o-Dz
	for grub-devel@gnu.org; Thu, 09 Mar 2006 06:07:29 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FHIzL-0000sT-UK
	for grub-devel@gnu.org; Thu, 09 Mar 2006 06:07:24 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FHIzK-0000qO-R4
	for grub-devel@gnu.org; Thu, 09 Mar 2006 06:07:23 -0500
Received: from [131.246.120.5] (helo=mailgate1.uni-kl.de)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1FHJ2N-0002T6-L7
	for grub-devel@gnu.org; Thu, 09 Mar 2006 06:10:32 -0500
Received: from itwm2.itwm.fhg.de (itwm2.itwm.fhg.de [131.246.191.3])
	by mailgate1.uni-kl.de (8.13.4/8.13.4/Debian-3) with ESMTP id
	k29B7JFn004581
	(version=TLSv1/SSLv3 cipher=EDH-RSA-DES-CBC3-SHA bits=168 verify=NOT)
	for <grub-devel@gnu.org>; Thu, 9 Mar 2006 12:07:19 +0100
Received: from mail2.itwm.fhg.de ([131.246.191.79]:41526)
	by itwm2.itwm.fhg.de with esmtps (TLSv1:DES-CBC3-SHA:168)
	(/C=DE/ST=Rheinland-Pfalz/L=Kaiserslautern/O=Fraunhofer
	ITWM/OU=SLG/CN=mail2.itwm.fhg.de/Email=postmaster@itwm.fraunhofer.de)(verified=1)
	(Exim 4.51 #1) id 1FHIzH-0006Zg-Gy
	for grub-devel@gnu.org; Thu, 09 Mar 2006 12:07:19 +0100
Message-ID: <44100C67.6000402@itwm.fraunhofer.de>
Date: Thu, 09 Mar 2006 12:07:19 +0100
From: Martin Vogt <vogt@itwm.fraunhofer.de>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US; rv:1.7.11) Gecko/20050727
X-Accept-Language: en, de
MIME-Version: 1.0
To: grub-devel@gnu.org
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-ITWM-Scanned-By: mail2.itwm.fhg.de
Subject: Status of UNDI Support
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
X-List-Received-Date: Thu, 09 Mar 2006 11:07:33 -0000

Hello grub2 developers,


I just tried pxegrub2, but I found out that the network support
is missing. (can load pxegrub, but no menu.lst or kernel etc....)

My experience with grub1 and the etherboot based nic support,
is that it does not work well, so I still use pxelinux.
I always thought that grub2 wont use etheboot and only supports UNDI,
like pxelinux.

Isnt it possible to re-use some UNDI support from pxelinux and put it
into grub2?


regards,

Martin






-- 




=============================================
 Martin Vogt
 ITWM - Fraunhofer Institut fuer
        Techno- und Wirtschaftsmathematik
 Fraunhofer-Platz 1
 D-67663 Kaiserslautern, Germany
 Tel. +49 (0) 631/31600 4356, Fax -5356
=============================================



