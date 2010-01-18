Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NWqp3-00072e-Ej
	for mharc-grub-devel@gnu.org; Mon, 18 Jan 2010 07:35:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NWqp0-00070u-Nx
	for grub-devel@gnu.org; Mon, 18 Jan 2010 07:35:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NWqp0-00070H-0V
	for grub-devel@gnu.org; Mon, 18 Jan 2010 07:35:06 -0500
Received: from [199.232.76.173] (port=52826 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NWqoz-000705-OX
	for grub-devel@gnu.org; Mon, 18 Jan 2010 07:35:05 -0500
Received: from qw-out-1920.google.com ([74.125.92.147]:64749)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bvk.groups@gmail.com>) id 1NWqoz-0003Kl-GV
	for grub-devel@gnu.org; Mon, 18 Jan 2010 07:35:05 -0500
Received: by qw-out-1920.google.com with SMTP id 9so62058qwj.24
	for <grub-devel@gnu.org>; Mon, 18 Jan 2010 04:35:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=DbJ9dzJs7k0rglqRgOU/lZzNQ1kDjeDYNEEmjT+w63o=;
	b=NA5f2+laPY+9kLG4rxqJd56Emf7LpkjLJ1dpJ2il0wUzGZ50kXBSFmRzBMiswJhtnw
	zy5/xpYwbDkvdnRaM2Y2jo1Ea/K317KAPfKKhkuV1DcfnR8ai7715/QgDnGjtMRAOX3e
	hv9k4Pg2gjh4ZAPvSQgKzB1o6mAhy+yGQ+E/o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=HXsfWo0eZW2Ig5utOosZ6tOw2sI+sPTrBS+hzWbCvxqdXakIhXQ9spSYOwlI0tVFoy
	59XKbeSdwDNySRT2caE/kiS2SuP6/2DSH2ZoN3nhTmzkfuheYUEmZq+mxeCxEXYtsxvH
	YIpPqz+/6mu2lS/GaRmfWevC1IYR8M2VPl3P0=
MIME-Version: 1.0
Received: by 10.220.124.13 with SMTP id s13mr2244239vcr.59.1263818104264; Mon, 
	18 Jan 2010 04:35:04 -0800 (PST)
In-Reply-To: <d019d53c1001090832h3ee862dbj32a91b4bc4aa612@mail.gmail.com>
References: <d019d53c1001090832h3ee862dbj32a91b4bc4aa612@mail.gmail.com>
Date: Mon, 18 Jan 2010 18:05:04 +0530
Message-ID: <d019d53c1001180435r8d1d176t29b2e64aa769dfcd@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] [RESEND] grub-script-check tool to validate grub.cfg 
	syntax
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
X-List-Received-Date: Mon, 18 Jan 2010 12:35:07 -0000

On Sat, Jan 9, 2010 at 10:02 PM, BVK Chaitanya <bvk.groups@gmail.com> wrote=
:
>
> Attached patch adds a new utility, grub-script-check that can be used
> to validate syntax of grub.cfg file generated using grub-mkconfig (or
> update-grub). =A0I had sent this patch earlier based on experimental
> branch, but resending it now based on trunk.
>


This patch has been committed to trunk with some minor changes, as
suggested by phcoder (in IRC).



--=20
bvk.chaitanya


