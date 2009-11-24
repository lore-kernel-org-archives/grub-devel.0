Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NCxIu-0005DH-FY
	for mharc-grub-devel@gnu.org; Tue, 24 Nov 2009 10:27:44 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NCxIr-00059V-LT
	for grub-devel@gnu.org; Tue, 24 Nov 2009 10:27:41 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NCxIm-000531-75
	for grub-devel@gnu.org; Tue, 24 Nov 2009 10:27:40 -0500
Received: from [199.232.76.173] (port=43756 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NCxIl-00052i-W6
	for grub-devel@gnu.org; Tue, 24 Nov 2009 10:27:36 -0500
Received: from mail-fx0-f213.google.com ([209.85.220.213]:48854)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1NCxIl-00037a-Kh
	for grub-devel@gnu.org; Tue, 24 Nov 2009 10:27:35 -0500
Received: by fxm5 with SMTP id 5so7407185fxm.8
	for <grub-devel@gnu.org>; Tue, 24 Nov 2009 07:27:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:from:date:x-google-sender-auth:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=CxN0Ha7TlVB1DQzfqrWV6L7CJeQgX/VAzFnIcO2czWA=;
	b=WHkBNTDjon96q79B+xpjZkqoFDztYC+JhUlmSsi3VLurv2nPIaREdPgJ3pi2PJ9ya5
	+sC06iftAALdB6emgmL4wwI581QpRZkxB5FHuB57EYMHu5UuUCpj8Ai98ebGIIvtaQah
	y3zksHs2o1TTjEvQmGqDwIcfFo7rUIfdNyuoI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type
	:content-transfer-encoding;
	b=TOcyhiSwrK6RarOTbflQtPLfyNSnsXYRvlz2sp1raHOzmu3P+jPCXxSZef1A760ByA
	5e6HI9seIZW+CXlSolzIgZ9rchxIIRuYYGvukrzxc/58CTlg35lpxMVPq+q/FGKmtjv8
	vCyYSdTsBxgciCOpxHXA0y/gOb5j0zKpKPmmA=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.239.167.83 with SMTP id f19mr656172hbe.34.1259076454097; Tue, 
	24 Nov 2009 07:27:34 -0800 (PST)
In-Reply-To: <20091124121027.GA317@thorin>
References: <20091124121027.GA317@thorin>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Tue, 24 Nov 2009 16:27:13 +0100
X-Google-Sender-Auth: a5a7e7c7498e8b6e
Message-ID: <a5d587fb0911240727v14777d94uc3cacb8b6528cc9@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: fonts for gfxmenu, help needed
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
X-List-Received-Date: Tue, 24 Nov 2009 15:27:42 -0000

2009/11/24 Robert Millan <rmh@aybabtu.com>:
>
> Hi,
>
> Help is needed in order to provide the last bit that will make gfxmenu
> functional: fonts of multiple sizes.
>
> The sample tarball at http://grub.gibibit.com/files/overlay_2009-07-19.ta=
r.gz
> includes a set of prebuilt fonts. =C2=A0They were built using a Java util=
ity
> which ended up being replaced with grub-mkfont in our repository.
>
> In order to provide the basic infrastructure so that theme authors can
> begin developing their artwork, we need GRUB to build fonts from the orig=
inal
> unifont files (unifont.bdf or unifont.pcf.gz).
>
> Can someone figure out appropiate parameters for grub-mkfont, such that
> when applied on unifont.bdf or unifont.pcf.gz they will output suitable
> PF2 font files? =C2=A0A font file is suitable if it can be used to replac=
e the
> prebuilt ones in overlay_2009-07-19.tar.gz and its themes can still use
> them.

I suspect what you are asking is impossible.

As far as I understand unifont is a single bitmap font in a single
pixel size and the tarball you sent contains multiple font faces in
multiple sizes.

It could be achieved by converting the said fonts rather than unifont
but it seems you want to avoid that for some reason.

Thanks

Michal


