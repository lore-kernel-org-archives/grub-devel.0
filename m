Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KtMJd-0007yw-65
	for mharc-grub-devel@gnu.org; Fri, 24 Oct 2008 09:02:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KtMJb-0007yP-89
	for grub-devel@gnu.org; Fri, 24 Oct 2008 09:02:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KtMJZ-0007yD-AM
	for grub-devel@gnu.org; Fri, 24 Oct 2008 09:02:53 -0400
Received: from [199.232.76.173] (port=39302 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KtMJY-0007yA-QD
	for grub-devel@gnu.org; Fri, 24 Oct 2008 09:02:52 -0400
Received: from ug-out-1314.google.com ([66.249.92.175]:1375)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jjscampos@gmail.com>) id 1KtMJY-0002rQ-FW
	for grub-devel@gnu.org; Fri, 24 Oct 2008 09:02:52 -0400
Received: by ug-out-1314.google.com with SMTP id z36so201598uge.17
	for <grub-devel@gnu.org>; Fri, 24 Oct 2008 06:02:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:from:to:references
	:in-reply-to:subject:date:message-id:mime-version:content-type
	:content-transfer-encoding:x-mailer:thread-index:content-language;
	bh=RDYYWjHttooH4b7fBw1/ILMz54duDChcT7bHKeRhOto=;
	b=cb1gLw7lVp7S+R1KCQmGwB95xGgkLAruAggh4uiBiGgu6xma0DzYloINJaSpn8PX2X
	XjCY+1Zf8M763deEQ4mtxYnADwxW8ldzyovNPtgWZy+ruJp7pnTuRharnTxQEnadJb60
	1YyRcHGL5PXzDxsVzH6psbyzQBCRQRCO0YSiI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=from:to:references:in-reply-to:subject:date:message-id:mime-version
	:content-type:content-transfer-encoding:x-mailer:thread-index
	:content-language;
	b=WYCxW7yjodRa74wgi9wgUHmdZiQtwx2iG7db4ZY5BuWnHXiCizRApX0Te/ZzA36ec+
	+opx+2vST1bLIUMs8M/S5quzMctX64yCe5x7bJC/O3HsBOs3O9NFPH/g+pJPYb8pmho1
	POAXHu05OEmYYX5AHY+itI0F19fspgAMOapf0=
Received: by 10.86.89.1 with SMTP id m1mr286582fgb.16.1224853370725;
	Fri, 24 Oct 2008 06:02:50 -0700 (PDT)
Received: from posto1e113 (fw-priv.eseig.wan.ipp.pt [193.136.56.222])
	by mx.google.com with ESMTPS id l12sm564916fgb.6.2008.10.24.06.02.48
	(version=SSLv3 cipher=RC4-MD5); Fri, 24 Oct 2008 06:02:49 -0700 (PDT)
From: =?utf-8?Q?Jos=C3=A9_Campos?= <jjscampos@gmail.com>
To: "'The development of GRUB 2'" <grub-devel@gnu.org>
References: <002a01c9343a$241456b0$6c3d0410$@com>
	<1224675082.4106.0.camel@fz.local>
In-Reply-To: <1224675082.4106.0.camel@fz.local>
Date: Fri, 24 Oct 2008 14:09:11 +0100
Message-ID: <001f01c935d9$b7095fb0$251c1f10$@com>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailer: Microsoft Office Outlook 12.0
Thread-Index: Ack0OdxESCxDhcQ0TYeJBT/l9FYKLwBn39dQ
Content-Language: pt
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: svn timed out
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
X-List-Received-Date: Fri, 24 Oct 2008 13:02:55 -0000

Hello,

When i try to trunk svn version off grub2 I receive the following =
message like bellow:

####

[root@Apolo ~]# svn co svn://svn.savannah.gnu.org/grub/trunk/grub2
svn: Can't connect to host 'svn.savannah.gnu.org': Connection timed out

####

Can you help me.

Thanks

-----Mensagem original-----
De: grub-devel-bounces+jjscampos=3Dgmail.com@gnu.org =
[mailto:grub-devel-bounces+jjscampos=3Dgmail.com@gnu.org] Em nome de =
Felix Zielcke
Enviada: quarta-feira, 22 de Outubro de 2008 12:31
Para: The development of GRUB 2
Assunto: Re: grub2 background_image difficulty

Am Mittwoch, den 22.10.2008, 12:34 +0100 schrieb Jos=C3=A9 Campos:
> I have both windows and linux(fedora core8) installed on.
>=20
>=20
> I have also installed grub2(v1.96, source compiled by me) as the boot
> loader.

Hello,

Don't use the 1.96 release from february but trunk SVN version.
There were many bugfixes since then and I think even in the png module
something was fixed in the last months.

--=20
Felix Zielcke



_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
http://lists.gnu.org/mailman/listinfo/grub-devel



