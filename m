Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f2iSc-0005Jx-OS
	for mharc-grub-devel@gnu.org; Sun, 01 Apr 2018 15:16:14 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55959)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pete@akeo.ie>) id 1f2iSa-0005JZ-Qr
	for grub-devel@gnu.org; Sun, 01 Apr 2018 15:16:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pete@akeo.ie>) id 1f2iSW-0007I3-2W
	for grub-devel@gnu.org; Sun, 01 Apr 2018 15:16:12 -0400
Received: from mail-wm0-x231.google.com ([2a00:1450:400c:c09::231]:36454)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <pete@akeo.ie>) id 1f2iSV-0007HS-Pz
	for grub-devel@gnu.org; Sun, 01 Apr 2018 15:16:08 -0400
Received: by mail-wm0-x231.google.com with SMTP id x82so23787862wmg.1
	for <grub-devel@gnu.org>; Sun, 01 Apr 2018 12:16:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=akeo-ie.20150623.gappssmtp.com; s=20150623;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-language:content-transfer-encoding;
	bh=4rzrj69sqKPxP3HsxOh63/3GcFqww3QuaWrGWuQpcz0=;
	b=ZrSEdYdJkqSEamLHEDmX8/Tu+VkJHLre9yPR5XshqGRCyhgD/anYcokSWldHo3Lj2h
	Zi9PlXnULElYa+VkzVYtxCcnoTLLxSdyVskwpEaWCYPs5RNbYFXflmPQAOv8O8O09mvb
	RwRkAw6F8NLpTISBZSA69hryuPvz8tYAeE3RXspMAWSsBThRZ7RCgYthdWBtQnapXI+4
	ZxQCmtq6bY83sxjYyeNgIa6vLfODEJ8PFKRPQSpm4WxSjaSjnF0uTzJdZazLDOFZHSt4
	D7S/2Wb937kJtt2NXeJyo4pFwWL9XFgkVaBEcKL2NbNjjqVvS5cUBdq7oEaxVb1Fi/RZ
	1+9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-language
	:content-transfer-encoding;
	bh=4rzrj69sqKPxP3HsxOh63/3GcFqww3QuaWrGWuQpcz0=;
	b=Xfb9sOl3QRaZVfVnrd0PhzkUd+MjRjzHtp3Diq4I9h02Vg7PbDSIYFIF3goFsGSJEm
	Q+/4lmuxQvIsNIr8BFtNbt4EEamHpsO+4UjV/bTKckKsRPCU5g+linnA+vdHyemUdiIX
	6oUDcG4IMvmkJfZOeRvKgo8t9ma4MJ3JRj8idzeyTz5Ele55a0Yg/uZeUuSe0nLQjLjW
	k8fr1S32tCW0uBQaiMlInw4QAE3FyrlGU75CDAJnXo408QNNuhK0P1exeysgaUI1Y+9e
	so/PNUpToveW2tE4FKRqFkBV1aq9N0g1yOshcH3NpdjMnJCswAyOqiYvW+5Q9SQpf1mW
	oybQ==
X-Gm-Message-State: AElRT7F+izdYjvkZjS5pd4eXegvpCzEHu5eIsz6kMZ3Xj7G00TQAsOBM
	95zyuz5+NTa5B4GNe/okilGH6/GMkt8=
X-Google-Smtp-Source: AIpwx4+96Rv2mFNEylo3CHdZKfUE4M71ywLqEuN50XKn7/COrHHAXQbU7FxeaQG/a+KGjS/Kl2PZfQ==
X-Received: by 10.80.245.165 with SMTP id u34mr10368797edm.100.1522610165972; 
	Sun, 01 Apr 2018 12:16:05 -0700 (PDT)
Received: from [10.0.0.101] ([84.203.79.98])
	by smtp.googlemail.com with ESMTPSA id
	m1sm3928534edd.26.2018.04.01.12.16.04 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 01 Apr 2018 12:16:04 -0700 (PDT)
Subject: Re: [PATCH] F2FS support
To: grub-devel@gnu.org
References: <76ef281d-68e7-6e0f-5607-ea6eb82c5949@akeo.ie>
	<20180328120452.GB31516@router-fw-old.local.net-space.pl>
	<a9f0a1a6-4dc2-bed2-0bd3-b613e1c0a857@akeo.ie>
	<7b880435b17b172ac3d562203a0a5ceddeebb726.camel@users.sourceforge.net>
From: Pete Batard <pete@akeo.ie>
Message-ID: <35e2ac74-3528-9032-f6a3-82940916ddbf@akeo.ie>
Date: Sun, 1 Apr 2018 20:16:03 +0100
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:52.0) Gecko/20100101
	Thunderbird/52.6.0
MIME-Version: 1.0
In-Reply-To: <7b880435b17b172ac3d562203a0a5ceddeebb726.camel@users.sourceforge.net>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-GB
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::231
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 01 Apr 2018 19:16:13 -0000

Sorry Paul, but I'm going to have to decline both requests.

There's only so much time I am willing to sink in an effort to remove 
one .patch file from my downstream repository (which is literally the 
only reason I have been pushing for F2FS GRUB integration), and these 
extra requirements are a deal breaker for me.

If this result in this patch being dropped, so be it.

Regards,

/Pete

On 2018.03.31 21:47, Paul Menzel wrote:
> Dear Pete,
> 
> 
> Am Donnerstag, den 29.03.2018, 17:08 +0100 schrieb Pete Batard:
>> Thanks for reviewing the patch.
>> Here's a v2 that takes your comments into account.
> 
> Could you please make the commit message title a statement by adding a
> verb?
> 
>> Add F2FS support
> 
> Could you additionally add an example to the commit message, how to
> test the support with QEMU? That would help me, test your patch.
> 
> 
> Thanks,
> 
> Paul
> 
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
> 


