Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I6Cn6-0002zu-Dc
	for mharc-grub-devel@gnu.org; Wed, 04 Jul 2007 17:53:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I6Cn5-0002yU-Qb
	for grub-devel@gnu.org; Wed, 04 Jul 2007 17:53:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I6Cn4-0002yI-6i
	for grub-devel@gnu.org; Wed, 04 Jul 2007 17:53:39 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I6Cn4-0002yF-3S
	for grub-devel@gnu.org; Wed, 04 Jul 2007 17:53:38 -0400
Received: from an-out-0708.google.com ([209.85.132.249])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jerone@gmail.com>) id 1I6Cn3-0006AI-Oa
	for grub-devel@gnu.org; Wed, 04 Jul 2007 17:53:37 -0400
Received: by an-out-0708.google.com with SMTP id c25so433077ana
	for <grub-devel@gnu.org>; Wed, 04 Jul 2007 14:53:36 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=jVpgjfT/NtXP7wviyjDJbVU+RGGn2Qg0cCKWwDrZfVjQ8fytF45AF/VR/RjKkjrEpeQfFVKRa/dYPNDBU2nDv6QlcFd14uagsj4ARLmtpcY6l63l1YuLwNLI4fS+5d9n2sx43TMwg1sga9UyC0NMtNbbwyCWW4wVd81M23cvvf4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=UH1pbYifQ1f+HE8ckiOclqodyR2sVwPZyV2Hs+EUAayZLAK15JkMUEenMLR/U+YIsP0z2ujS5JDEoeVJad8qbvWWVdOJPvNYk4nQwmrXt+ynZ1jBpOfq/5ZN0WeU/6uz+muZM68qv0x2vxRvZNxnZC/cmDzn4ARKhFSDTyqfRlg=
Received: by 10.100.105.18 with SMTP id d18mr5026838anc.1183586016125;
	Wed, 04 Jul 2007 14:53:36 -0700 (PDT)
Received: by 10.100.91.2 with HTTP; Wed, 4 Jul 2007 14:53:36 -0700 (PDT)
Message-ID: <9f50a7a00707041453s671d7e57kdd8b378c3dd240b2@mail.gmail.com>
Date: Wed, 4 Jul 2007 16:53:36 -0500
From: "Jerone Young" <jerone@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <200707042140.15118.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <200707042140.15118.okuji@enbug.org>
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: Re: GPL version 3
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
X-List-Received-Date: Wed, 04 Jul 2007 21:53:39 -0000

I think we should leave Grub Legacy GPL v2 and move Grub 2 to GPL v3.
Given Grub Legacy really has had little work on it and most distros
are maintaining their own patches anyway. With little to no work on
Grub Legacy going on anyway, no reason to create work for it :-) . I
see Grub Legacy dieing off once Grub 2 is ready for prime time.

Best to move the new license to the new upcoming code base and leave
the old code base be.


On 7/4/07, Yoshinori K. Okuji <okuji@enbug.org> wrote:
> Hello,
>
> I would like to discuss the possibility of migrating to GPL version 3. As you
> know, GPLv3 has been published, and all GNU software is recommended to
> migrate from GPLv2 to GPLv3.
>
> When we look at only GRUB 2, there should be no problem. Nearly all code is
> copyrighted by the Free Software Foundation, Inc., and the rest is licensed
> under GPLv2 or later (such as LZO). The disadvantage I can think of is only
> that we will not be able to reuse GPLv2-only code in the future (e.g. Linux),
> but I don't think this is so important, because we have always been producing
> code ourselves for technical reasons.
>
> My question is about GRUB Legacy. As GRUB Legacy contains some GPLv2-only code
> from Linux, it is not easy to migrate to GPLv3. If we want to migrate, we
> must drop out such code, and rewrite that or port code from GRUB 2. Honestly,
> I don't think this is worth doing.
>
> So I bet that GRUB Legacy should remain under GPLv2. But this can cause some
> problem potentially. Let's say, we find the same bug both in GRUB Legacy and
> in GRUB 2. In the current trend, the bug would be fixed in GRUB 2 sooner. But
> this fix may not be backported to GRUB Legacy as it is, once GRUB 2 migrates
> to GPLv3, because of the license incompatibility. Thus this means that the
> maintenance of GRUB Legacy would be harder.
>
> Given the fact that nobody is really willing to maintain GRUB Legacy, we need
> to consider which is more important, migrating to GPLv3, or keeping it easy
> to backport fixes to GRUB Legacy from GRUB 2. I myself prefer to migrate to
> GPLv3, and just forget about GRUB Legacy, of which I have been dreaming all
> the time. But I think it would be fair to ask others' opinions before making
> the decision.
>
> So what do you think?
>
> Okuji
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


