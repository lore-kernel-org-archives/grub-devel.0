Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MVtrp-0007wB-H0
	for mharc-grub-devel@gnu.org; Tue, 28 Jul 2009 17:05:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MVtrn-0007va-JP
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:05:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MVtri-0007t3-OK
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:05:47 -0400
Received: from [199.232.76.173] (port=55942 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MVtri-0007ss-I4
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:05:42 -0400
Received: from mx20.gnu.org ([199.232.41.8]:3767)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <phcoder@gmail.com>) id 1MVtrh-0002xN-RR
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:05:42 -0400
Received: from mail-bw0-f217.google.com ([209.85.218.217])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MVtrg-0001cu-9a
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:05:40 -0400
Received: by bwz17 with SMTP id 17so399767bwz.42
	for <grub-devel@gnu.org>; Tue, 28 Jul 2009 14:05:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=sfELT24Kldy2mmAyHW5iOg+8k7FgwB2l5iaQr7FgQZM=;
	b=u5ax78p8xCFbjz+yOnjANlrNbivxxStSF7vntDq+XCAQKMp+R9oAj7BgoN5ZN2vJ7n
	/mn6840GAND/CmM7yKn5fqBPjdqPlEc65HLGrCEmWv9rE1TWgEBvxJCw/Wi+QKV+HaEr
	NGVbE9GqTekKNh49SIAUQia3gs2s8tcOGBSq0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=a5LseYot7UiKE7zaYa7ldJa5cOL8GlAOri+vb+kPhjAccFYDhm3zr5Pb9r04cwxvUi
	LNLo4Ul9/iqajw4KRRTwaw6lZVMek4WyXUbmMgT80swHPRwt35COnKSk9kJZgaDHFl7M
	zNEx1CMrgYJ3RiI/q+eHwQn9BC8HI2qZD6168=
MIME-Version: 1.0
Received: by 10.204.101.2 with SMTP id a2mr4720035bko.104.1248815137981; Tue, 
	28 Jul 2009 14:05:37 -0700 (PDT)
In-Reply-To: <20090728181513.GK32726@thorin>
References: <d7ead6de0907271603w4d9c231cwf72c1cae16f9b64a@mail.gmail.com>
	<20090728181513.GK32726@thorin>
Date: Tue, 28 Jul 2009 23:05:37 +0200
Message-ID: <d7ead6de0907281405p879f50bv697420c8275b8fbd@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] Fix CPUID documentation and return values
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
X-List-Received-Date: Tue, 28 Jul 2009 21:05:48 -0000

On Tue, Jul 28, 2009 at 8:15 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Tue, Jul 28, 2009 at 01:03:51AM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> Hello. CPUID command currently doesn't return a real grub_err_t and
>> errors aren't set which doesn't fit in grub2's design.
>> Addirionally "help cpuid" doesn't give really useful info. So for
>> future expandability and less confusion I propose the attached patch
>> partially based on original patch by Robert Millan
>
> Hi,
>
> I don't remember about this patch. =A0I assume I wrote it in 2007 when
> merging cpuid support for first time.
Yes, it is.
> =A0Any idea why it wasn't it committed
> back then?
>
None. Yoshinori K Okuji approved it here:
http://lists.gnu.org/archive/html/grub-devel/2007-05/msg00148.html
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


