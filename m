Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MdnFi-00009D-Op
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2009 11:39:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MdnFh-000097-Gv
	for grub-devel@gnu.org; Wed, 19 Aug 2009 11:39:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MdnFc-00008t-4T
	for grub-devel@gnu.org; Wed, 19 Aug 2009 11:39:04 -0400
Received: from [199.232.76.173] (port=39765 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MdnFb-00008q-VN
	for grub-devel@gnu.org; Wed, 19 Aug 2009 11:39:00 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:55814)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MdnFb-0000AQ-FB
	for grub-devel@gnu.org; Wed, 19 Aug 2009 11:38:59 -0400
Received: by fxm26 with SMTP id 26so3547670fxm.42
	for <grub-devel@gnu.org>; Wed, 19 Aug 2009 08:38:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=IsWRUBMuQb9s5BQD1nP+gUmuO9zLvClAJuJn87J45us=;
	b=LGWX2/F9rDxEG1lVlDj0+YwSU+nUdxB7VMHjfq0f9rtbJ7+f7/uYcNJg29NcJWQD3j
	I4Zz/iWZC8wrIdU4iFxegpHmjgpEmCkVvzJCRaDccVLHa9XE1uhTJW8pMP7BP1+8sBHy
	IsZm2ppNgrM5flpwosic0eXfZpxcv5umhPy3Q=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=KOwM12tulKhKyUqToUWphFkBPEHiYnb5v1DvjSGnIpFqMbUvVNJRACREsVAiV2zQAA
	bCQyutS4sVzdhVdb68y77/3iE+Qdm0DX1ECO5rsnfG72dg5fZql6TOWM95rUs7CixQ4T
	WQ7ORUzwE9be4MuWoqZ4HvEctm6IdKpQ/7Ao8=
MIME-Version: 1.0
Received: by 10.204.34.70 with SMTP id k6mr4972658bkd.178.1250696338648; Wed, 
	19 Aug 2009 08:38:58 -0700 (PDT)
In-Reply-To: <20090819153453.GG7859@thorin>
References: <d7ead6de0908190454p48dc43fche73e968f8523e835@mail.gmail.com>
	<20090819153453.GG7859@thorin>
Date: Wed, 19 Aug 2009 17:38:58 +0200
Message-ID: <d7ead6de0908190838n635efb79hbfb4b3b45c410885@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] import multiboot1 specification in grub trunk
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
X-List-Received-Date: Wed, 19 Aug 2009 15:39:06 -0000

On Wed, Aug 19, 2009 at 5:34 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Wed, Aug 19, 2009 at 01:54:46PM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> This is a dirty import of multiboot specification from grub1. It
>> doesn't compile it unless explicitly requested since we don't have
>> appropriate autoconf tests yet. The main goal is to leave no current
>> documentation in grub1 trunk. Everything in this patch is copy-pasted
>> from grub1
>
> Actually, my plan was to move this to a separate module. =A0I even sent a=
 patch,
> long ago.
It would be ok with me to do so.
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


