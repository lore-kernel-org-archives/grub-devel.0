Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KtNgk-0004rH-3y
	for mharc-grub-devel@gnu.org; Fri, 24 Oct 2008 10:30:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KtNgi-0004qM-1e
	for grub-devel@gnu.org; Fri, 24 Oct 2008 10:30:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KtNgg-0004pj-9N
	for grub-devel@gnu.org; Fri, 24 Oct 2008 10:30:51 -0400
Received: from [199.232.76.173] (port=59377 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KtNgg-0004pg-3X
	for grub-devel@gnu.org; Fri, 24 Oct 2008 10:30:50 -0400
Received: from fg-out-1718.google.com ([72.14.220.154]:40494)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jjscampos@gmail.com>) id 1KtNgf-0005oC-Gx
	for grub-devel@gnu.org; Fri, 24 Oct 2008 10:30:50 -0400
Received: by fg-out-1718.google.com with SMTP id l26so1013927fgb.30
	for <grub-devel@gnu.org>; Fri, 24 Oct 2008 07:30:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:from:to:subject:date
	:message-id:mime-version:content-type:content-transfer-encoding
	:x-mailer:thread-index:content-language;
	bh=7kmyYYTLzVg+kOg80npY29W+25hHly/tcUVihJq1DoE=;
	b=Lq/KXV6rVAGW0voE4TyZ1mzL0g+8wmtliP1xacLcdh1+p0fIxznTnRVqmf0Btj9B95
	Dfyi4kVb1NUpPDvIXZmbO6mZTlYjh2LtmIsGk+oWaK6O9FX/NJDFsUVXaAYpJL8Nyeyt
	YI8u/ga928qrgKldhTA2YT31/wgCnW4jFYCBU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=from:to:subject:date:message-id:mime-version:content-type
	:content-transfer-encoding:x-mailer:thread-index:content-language;
	b=n78rxyQZ2h8Shp5UqihkDdPVCzedW3/eMApVf5DZUBR4Xct4eZgygtRRnm/hKcNQ/8
	lERe/yFaq2rTssy+o/Hi9Wqow8f9QxZpglENv/9a93BRsUiDnCeJnkBpLlyin6MSoqk3
	S8QTiNPL7tYKBTpyTNkfFNvUOHpPqfnGcbbqk=
Received: by 10.181.61.9 with SMTP id o9mr828986bkk.86.1224858647878;
	Fri, 24 Oct 2008 07:30:47 -0700 (PDT)
Received: from posto1e113 (fw-priv.eseig.wan.ipp.pt [193.136.56.222])
	by mx.google.com with ESMTPS id 3sm644443fge.3.2008.10.24.07.30.45
	(version=SSLv3 cipher=RC4-MD5); Fri, 24 Oct 2008 07:30:47 -0700 (PDT)
From: =?utf-8?Q?Jos=C3=A9_Campos?= <jjscampos@gmail.com>
To: "'The development of GRUB 2'" <grub-devel@gnu.org>
Date: Fri, 24 Oct 2008 15:37:08 +0100
Message-ID: <002301c935e6$0063f1f0$012bd5d0$@com>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailer: Microsoft Office Outlook 12.0
Thread-Index: Ack14ILKgpZmjzAVTqSNlTBzXqvHNgABGuZw
Content-Language: pt
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: FW: svn timed out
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
X-List-Received-Date: Fri, 24 Oct 2008 14:30:52 -0000

Hello

Just try the command you mentioned and got the same error:

###

[root@Apolo ~]# svn co svn://svn.sv.gnu.org/grub/trunk/grub2=20
svn: Can't connect to host 'svn.sv.gnu.org': Connection timed out
[root@Apolo ~]#

###

Sorry, perhaps I'm doing something wrong... I' have already stop =
iptables...


Appreciate any help.

Jos=C3=A9 Campos

-----Mensagem original-----
De: grub-devel-bounces+jjscampos=3Dgmail.com@gnu.org =
[mailto:grub-devel-bounces+jjscampos=3Dgmail.com@gnu.org] Em nome de =
Manoel
Enviada: sexta-feira, 24 de Outubro de 2008 14:57
Para: The development of GRUB 2
Assunto: Re: svn timed out


You should use this
svn co svn://svn.sv.gnu.org/grub/trunk/grub2=20


On Fri, 2008-10-24 at 14:09 +0100, Jos=C3=A9 Campos wrote:
> Hello,
>=20
> When i try to trunk svn version off grub2 I receive the following =
message like bellow:
>=20
> ####
>=20
> [root@Apolo ~]# svn co svn://svn.savannah.gnu.org/grub/trunk/grub2
> svn: Can't connect to host 'svn.savannah.gnu.org': Connection timed =
out
>=20
> ####
>=20
> Can you help me.
>=20
> Thanks
>=20
> -----Mensagem original-----
> De: grub-devel-bounces+jjscampos=3Dgmail.com@gnu.org =
[mailto:grub-devel-bounces+jjscampos=3Dgmail.com@gnu.org] Em nome de =
Felix Zielcke
> Enviada: quarta-feira, 22 de Outubro de 2008 12:31
> Para: The development of GRUB 2
> Assunto: Re: grub2 background_image difficulty
>=20
> Am Mittwoch, den 22.10.2008, 12:34 +0100 schrieb Jos=C3=A9 Campos:
> > I have both windows and linux(fedora core8) installed on.
> >=20
> >=20
> > I have also installed grub2(v1.96, source compiled by me) as the =
boot
> > loader.
>=20
> Hello,
>=20
> Don't use the 1.96 release from february but trunk SVN version.
> There were many bugfixes since then and I think even in the png module
> something was fixed in the last months.
>=20
--=20
Best Regards,

Manoel Abranches <mrabran@linux.vnet.ibm.com>
IBM Linux Technology Center Brazil



_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
http://lists.gnu.org/mailman/listinfo/grub-devel



