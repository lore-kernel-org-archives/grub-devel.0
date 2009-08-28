Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mh163-0003Wk-Jb
	for mharc-grub-devel@gnu.org; Fri, 28 Aug 2009 09:02:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mh160-0003UZ-Ho
	for grub-devel@gnu.org; Fri, 28 Aug 2009 09:02:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mh15v-0003TV-M6
	for grub-devel@gnu.org; Fri, 28 Aug 2009 09:02:24 -0400
Received: from [199.232.76.173] (port=34462 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mh15u-0003T7-07
	for grub-devel@gnu.org; Fri, 28 Aug 2009 09:02:18 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:51317)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mh15t-0001U8-Ed
	for grub-devel@gnu.org; Fri, 28 Aug 2009 09:02:17 -0400
Received: by bwz22 with SMTP id 22so1872075bwz.42
	for <grub-devel@gnu.org>; Fri, 28 Aug 2009 06:02:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=MOMIqSLKFmKqwI7cbrE0dMEbnfNWsaPX+k3RcEAmJnE=;
	b=ASDmnIOsqRgjHWd6q/XOLeN2yOiBQ9jxRxMqu0XW0MQBPFmJYVJdDexW7zDIjFRmCJ
	8WppABkKkARHNvH/UB54wOrVsv1vUXsEXeS902MwxdE2i0CXp42OzyCEVrorQ/aryAKR
	WPs/Xhu5E8CGvNMCfQ6QjSGu5SlQZhSwbh/do=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=xDGvDOrF0eLnjdVkcJJwKKwJMxpuo4jAKvoEu4S6k1gjSbKME/uVb2OTRAzsDRtpCs
	Gfzrd7c+XYO35/iUsrErDGWFsod6SisZBn8b9/eEwWKUja+rDauKdbC1wpTmc8+oAlcc
	CuK5PAscUe7UGCj0bLTF/bb2dVApAtPflzP6Q=
MIME-Version: 1.0
Received: by 10.204.34.200 with SMTP id m8mr913316bkd.73.1251464536418; Fri, 
	28 Aug 2009 06:02:16 -0700 (PDT)
In-Reply-To: <20090823230925.GB26096@thorin>
References: <d7ead6de0908141353j1f8b394axd9c7c14b9272977c@mail.gmail.com>
	<1250287249.8137.65.camel@mj>
	<d7ead6de0908190305o39906fbo3ac31665d050ca75@mail.gmail.com>
	<1250806584.2668.61.camel@mj> <20090823104031.GF4130@thorin>
	<d7ead6de0908230404r15fdd3d6tdf05336b161def9e@mail.gmail.com>
	<20090823230925.GB26096@thorin>
Date: Fri, 28 Aug 2009 15:02:16 +0200
Message-ID: <d7ead6de0908280602r6e2a49d7k9fe157259bf57523@mail.gmail.com>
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
X-List-Received-Date: Fri, 28 Aug 2009 13:02:25 -0000

Comitted

On Mon, Aug 24, 2009 at 1:09 AM, Robert Millan<rmh@aybabtu.com> wrote:
> On Sun, Aug 23, 2009 at 01:04:30PM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> On Sun, Aug 23, 2009 at 12:40 PM, Robert Millan<rmh@aybabtu.com> wrote:
>> > On Thu, Aug 20, 2009 at 06:16:24PM -0400, Pavel Roskin wrote:
>> >> I don't think we should rename "byte_order" to "unused". =A0Just beca=
use
>> >> we doesn't use it now to determine the endianess,
>> >
>> > Shouldn't we be checking for it? =A0(and error out if mismatch).
>> This field is unstraightforward to use. We already have the same
>> information from the magic (which is stored in native-endian). I feel
>> like checking additional field will just lead to rejected FS
>> especially if I don't get this field right. In other words I prefer to
>> keep complexity to minimum especially in parts of code not used
>> extensively.
>
> As long as you're confident that we're discarding invalid FS reliably, no
> problem with it.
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


