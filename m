Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NTeLm-0007Ks-DF
	for mharc-grub-devel@gnu.org; Sat, 09 Jan 2010 11:39:42 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NTeLk-0007Kj-GY
	for grub-devel@gnu.org; Sat, 09 Jan 2010 11:39:40 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NTeLf-0007FP-AT
	for grub-devel@gnu.org; Sat, 09 Jan 2010 11:39:39 -0500
Received: from [199.232.76.173] (port=42198 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NTeLf-0007F7-4s
	for grub-devel@gnu.org; Sat, 09 Jan 2010 11:39:35 -0500
Received: from mail-gx0-f224.google.com ([209.85.217.224]:35236)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bakshi12@gmail.com>) id 1NTeLe-0001NW-Qq
	for grub-devel@gnu.org; Sat, 09 Jan 2010 11:39:34 -0500
Received: by gxk24 with SMTP id 24so20261688gxk.6
	for <grub-devel@gnu.org>; Sat, 09 Jan 2010 08:39:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:date:from:to:subject
	:message-id:in-reply-to:references:x-mailer:mime-version
	:content-type:content-transfer-encoding;
	bh=9+PzL+jDuX9Z+1EjXmt9RzsxbsPxHCA+D3ln+ThXjDE=;
	b=H4oyMOQ4W96B9EOkOTaOriY7+KvWDgecOgmWKGpVQuMULwMgHpxPBfOtZdyyxAqnlH
	FvNEcrd6NeGk9WOUDSHmfhYGSXeC7DRYZtTKCX9vcy/g8Pc6Tv3B0hAJPV5CW2MG4sYJ
	XW3pUKMzyXC6DifhF/m7rN/BauNKV+7lr9904=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=date:from:to:subject:message-id:in-reply-to:references:x-mailer
	:mime-version:content-type:content-transfer-encoding;
	b=pqp3QfNYYnwobOEwGk7EynARnw1rmzWh8SQ9OXFNnSxYlj+dAUpXRE5ZYkzYl1i7/R
	zYbi0IRONnahOuaknz1tPx39F3au1Ex7eKkCHERvASR2ebXwyIlT3j5TuwcUytxFoF22
	yE9nbiMWUTezmmIlg+qFWXZjMu5pQljHUAPVY=
Received: by 10.150.120.34 with SMTP id s34mr4307845ybc.304.1263055173193;
	Sat, 09 Jan 2010 08:39:33 -0800 (PST)
Received: from shiva.selfip.org ([115.187.36.186])
	by mx.google.com with ESMTPS id 8sm8365872ywg.49.2010.01.09.08.39.30
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 09 Jan 2010 08:39:32 -0800 (PST)
Date: Sat, 9 Jan 2010 22:01:34 +0530
From: "J. Bakshi" <bakshi12@gmail.com>
To: grub-devel@gnu.org
Message-ID: <20100109220134.1057d987@shiva.selfip.org>
In-Reply-To: <4B485BE2.6020707@gmail.com>
References: <20100109155032.762b3bf3@shiva.selfip.org>
	<4B485BE2.6020707@gmail.com>
X-Mailer: Claws Mail 3.7.3 (GTK+ 2.18.3; i486-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: gfxmenu not working in debian testing ( aka squeeze )
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 09 Jan 2010 16:39:40 -0000

On Sat, 09 Jan 2010 11:35:14 +0100
Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> wrote:

<snip>
> >
> > Have I missed something in my config=20
> You missed loadfont and terminal_output gfxterm statements. I
> recommend using TERMINAL_OUTPUT=3Dgfxterm and GRUB_THEME=3D
>=20
> /boot/grub/themes/winter/theme.txt
</snip>

Thanks for your response but as Felix Zielcke pointed out that testing bran=
ch is not supporting gfxmenu at present.



