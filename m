Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfaV0-0007Qy-IV
	for mharc-grub-devel@gnu.org; Mon, 24 Aug 2009 10:26:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfaUx-0007Qg-P7
	for grub-devel@gnu.org; Mon, 24 Aug 2009 10:26:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfaUt-0007OJ-1g
	for grub-devel@gnu.org; Mon, 24 Aug 2009 10:26:15 -0400
Received: from [199.232.76.173] (port=52752 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfaUs-0007OG-Rw
	for grub-devel@gnu.org; Mon, 24 Aug 2009 10:26:10 -0400
Received: from mail-ew0-f211.google.com ([209.85.219.211]:64170)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MfaUs-0001jF-2R
	for grub-devel@gnu.org; Mon, 24 Aug 2009 10:26:10 -0400
Received: by mail-ew0-f211.google.com with SMTP id 7so2465627ewy.31
	for <grub-devel@gnu.org>; Mon, 24 Aug 2009 07:26:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=jnjeRBiNRtIEMjsMn6MjRXjcrD4plQf/WsUUtkIQYeQ=;
	b=cC4i60TLVgxBGGUEZoe30Tvc/p95xzVEDAYrR2ksFX6ebo14I6gGTbVScGRAch4J4n
	78b3jdv8TcbtPbgTtYmp/O3Z7IUf18L+dKGsXtDW/8TkLuzTnu+6gghMox71VGh33yGi
	Rk77pg+8J1pz7mbaGNECd94ooru0U8ouWBlU0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=paQ1bw53f95OJ77qltuQRFzpltbx0EfucD8MCm4x5WJueMAY5MsnNfF9qu6dpryBRy
	1wyurDKLPHGvI7vZJFsJq5ypfj1Q5avTCeTakW68+OZQIw2BROL5GP96FQ+/NkM8EKTE
	iF2+3/2Q9ssv9S5l3oAhn70zNdQ87BHqzeCuA=
MIME-Version: 1.0
Received: by 10.210.80.17 with SMTP id d17mr4411912ebb.67.1251123969208; Mon, 
	24 Aug 2009 07:26:09 -0700 (PDT)
In-Reply-To: <20090810164117.GC11691@riva.ucam.org>
References: <20090810110102.GP11691@riva.ucam.org>
	<20090810114940.GI9344@thorin> <20090810115835.GU11691@riva.ucam.org>
	<20090810151541.GB11134@thorin> <20090810154933.GA11691@riva.ucam.org>
	<d7ead6de0908100927x3482ca60q8760ad005b248e04@mail.gmail.com>
	<20090810164117.GC11691@riva.ucam.org>
Date: Mon, 24 Aug 2009 16:26:09 +0200
Message-ID: <d7ead6de0908240726l7bf6b336re6297ea5071b0e76@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Improve handling of "keep" in gfxpayload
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
X-List-Received-Date: Mon, 24 Aug 2009 14:26:16 -0000

On Mon, Aug 10, 2009 at 6:41 PM, Colin Watson<cjwatson@ubuntu.com> wrote:
> On Mon, Aug 10, 2009 at 06:27:04PM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> Framebuffer console works just fine with no KMS if video mode is
>> already set and video parameters passed. At least technically.
>
> Feel free to show me what I'm doing wrong, but it demonstrably does not
> work right now and right here, and Matthew Garrett (whose opinion I
> value very highly when it comes to kernelspace) says that the code
> necessary to make this work does not exist in Linux right now.
>

AFAIK efifb does exactly that. Try adding efifb keyword to linux command li=
ne.

>> Just that you won't be able to do fancy stuff like acceleration before
>> you load complete drivers. An example of OS which boots in such mode
>> is OSX - it continues in the mode set by booter and uses the video for
>> showing either scroll wheel or text.
>
> That means it's theoretically possible, certainly, but that wasn't my
> point - the fact is that it doesn't work with Linux today, and whether
> OS X can do it is not really directly relevant to that.
>
> Regards,
>
> --
> Colin Watson =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 [cjwatson@ubuntu.com]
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


