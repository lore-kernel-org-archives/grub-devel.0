Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L7YBR-0000bS-Eh
	for mharc-grub-devel@gnu.org; Tue, 02 Dec 2008 11:33:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L7YBQ-0000bC-8g
	for grub-devel@gnu.org; Tue, 02 Dec 2008 11:33:08 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L7YBO-0000aV-QV
	for grub-devel@gnu.org; Tue, 02 Dec 2008 11:33:07 -0500
Received: from [199.232.76.173] (port=43578 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L7YBO-0000aD-J5
	for grub-devel@gnu.org; Tue, 02 Dec 2008 11:33:06 -0500
Received: from web31605.mail.mud.yahoo.com ([68.142.198.151]:41163)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <viswesh_vichu@yahoo.com>) id 1L7YBO-0000zt-3h
	for grub-devel@gnu.org; Tue, 02 Dec 2008 11:33:06 -0500
Received: (qmail 63393 invoked by uid 60001); 2 Dec 2008 16:33:04 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=X-YMail-OSG:Received:X-Mailer:References:Date:From:Subject:To:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID;
	b=CluVGNRaM5o38ai9WKzL/TntgKIgSyhp+tz1FxM9ylRSy1B711mMWjE+C73z81onGYkIEKHAedzapLp9H4dX8gAHFlIK3hUXRSSmhUMew25jIFqxgwi4uPiqm7vag9cfO8csAs1/RfDOlyDDrmLf65OX3jYJl34aZzCxZf05KEE=;
X-YMail-OSG: G_1iODkVM1n42UkjHFb9eg2ZfsQINaupcvoltvibBZBKnbUI7EFl3m5CmkKa32hkk22MPfX.AvNvZEKir6rNldpHwKtMOKv9UVuqiHVUhj5gwfknSO3OcZduJXTVc01wZuhdbz1EmDAGWNn8JsZHja7RY3ULSmT8C3e2BP75NwncEtkAWYxp9sw_iSA-
Received: from [122.166.178.52] by web31605.mail.mud.yahoo.com via HTTP;
	Tue, 02 Dec 2008 08:33:04 PST
X-Mailer: YahooMailRC/1155.32 YahooMailWebService/0.7.260.1
References: <1228234160.6267.62.camel@manoel-laptop>
Date: Tue, 2 Dec 2008 08:33:04 -0800 (PST)
From: Viswesh S <viswesh_vichu@yahoo.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
Message-ID: <579032.63140.qm@web31605.mail.mud.yahoo.com>
X-detected-operating-system: by monty-python.gnu.org: FreeBSD 6.x (1)
Subject: Re: device.map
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
X-List-Received-Date: Tue, 02 Dec 2008 16:33:08 -0000

=0A=0A----- Original Message ----=0A> From: Manoel Rebelo Abranches <mrabra=
n@linux.vnet.ibm.com>=0A> To: The development of GRUB 2 <grub-devel@gnu.org=
>=0A> Sent: Tuesday, 2 December, 2008 9:39:20 PM=0A> Subject: device.map=0A=
> =0A> Can someone show me where grub2 uses device.map? I'm having a hard t=
ime=0A> finding it in source.=0A> =0A> Thanks.=0A> -- =0A> Best Regards,=0A=
> =0A> Manoel Abranches =0A> IBM Linux Technology Center Brazil=0A> =0A> =
=0A> =0A> _______________________________________________=0A> Grub-devel ma=
iling list=0A> Grub-devel@gnu.org=0A> http://lists.gnu.org/mailman/listinfo=
/grub-devel=0A=0APlease have a look at the grub-install script or grub-mkde=
vice map scripts present in /usr/local/sbin/grub- * .=0A=0ATo get this you =
might have to do grub-install "boot disk" =0A=0Aif ide drives , then boot d=
isk =3D /dev/hda=A0 (or) hdb .....based on which ide hard drive=0Aif sata d=
rives use sda, sdb ...similarly....=0A=0AViswesh=0A=0A=0A      Did you know=
? You can CHAT without downloading messenger. Go to http://in.webmessenger.=
yahoo.com/


