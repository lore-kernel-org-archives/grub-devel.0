Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfAsJ-0004yE-1O
	for mharc-grub-devel@gnu.org; Sun, 23 Aug 2009 07:04:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfAsH-0004wy-1R
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:04:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfAsC-0004uR-AY
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:04:36 -0400
Received: from [199.232.76.173] (port=57102 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfAsC-0004uM-2J
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:04:32 -0400
Received: from mail-ew0-f211.google.com ([209.85.219.211]:42412)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MfAsB-0006iu-DF
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:04:31 -0400
Received: by ewy7 with SMTP id 7so1702768ewy.31
	for <grub-devel@gnu.org>; Sun, 23 Aug 2009 04:04:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=b1QHiVbJeP2SiWbLLiOBsJ2vl/G4q4iHB0jAWtBNjtg=;
	b=VQ9kxTXTgkhMLo0s6yWltCyOUNpJb1Uu4z0/F616k4t99EmhFymIzzIynSsgYlx8wl
	hFe2KjGo6GvitbZF6mhCaAeBqLIKPdo7LVlsgtef/FH0SEp+SMm0Zk3ABXx17lL5F/ai
	P7ocrhPFYPBmZMlEJR/USHdb+2WnNDBkVZSjY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=M2H3onCwHe46iky7NsppdbRhj9WMVByJC9btY89JxkHl12rWv+R3PBqajI3a6VbEGA
	qAUEIhkwgNAEvtIIW8uF3vALbL+Df8CBRxCOpjxUwSx4GMx2Ig98l5KkM/bAbOByNbUf
	9VK10svolHjaL241HNnqlQ44LfsJmrTbeb4tI=
MIME-Version: 1.0
Received: by 10.210.90.13 with SMTP id n13mr3529615ebb.8.1251025470485; Sun, 
	23 Aug 2009 04:04:30 -0700 (PDT)
In-Reply-To: <20090823104031.GF4130@thorin>
References: <d7ead6de0908141353j1f8b394axd9c7c14b9272977c@mail.gmail.com>
	<1250287249.8137.65.camel@mj>
	<d7ead6de0908190305o39906fbo3ac31665d050ca75@mail.gmail.com>
	<1250806584.2668.61.camel@mj> <20090823104031.GF4130@thorin>
Date: Sun, 23 Aug 2009 13:04:30 +0200
Message-ID: <d7ead6de0908230404r15fdd3d6tdf05336b161def9e@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Split big and little endian BeFS and AtheFS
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
X-List-Received-Date: Sun, 23 Aug 2009 11:04:37 -0000

On Sun, Aug 23, 2009 at 12:40 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Thu, Aug 20, 2009 at 06:16:24PM -0400, Pavel Roskin wrote:
>> I don't think we should rename "byte_order" to "unused". =A0Just because
>> we doesn't use it now to determine the endianess,
>
> Shouldn't we be checking for it? =A0(and error out if mismatch).
This field is unstraightforward to use. We already have the same
information from the magic (which is stored in native-endian). I feel
like checking additional field will just lead to rejected FS
especially if I don't get this field right. In other words I prefer to
keep complexity to minimum especially in parts of code not used
extensively.
>
> --
> Robert Millan
>
> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when =
(and
> =A0how) you may access your data; but nobody's threatening your freedom: =
we
> =A0still allow you to remove your data and not access it at all."
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


