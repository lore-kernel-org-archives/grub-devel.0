Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1exf5v-0000tk-Az
	for mharc-grub-devel@gnu.org; Sun, 18 Mar 2018 16:39:55 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48092)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pete@akeo.ie>) id 1exf5s-0000sE-QE
	for grub-devel@gnu.org; Sun, 18 Mar 2018 16:39:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pete@akeo.ie>) id 1exf5o-0006FO-Q2
	for grub-devel@gnu.org; Sun, 18 Mar 2018 16:39:52 -0400
Received: from mail-wm0-x234.google.com ([2a00:1450:400c:c09::234]:52310)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <pete@akeo.ie>) id 1exf5o-0006El-EE
	for grub-devel@gnu.org; Sun, 18 Mar 2018 16:39:48 -0400
Received: by mail-wm0-x234.google.com with SMTP id l9so2596934wmh.2
	for <grub-devel@gnu.org>; Sun, 18 Mar 2018 13:39:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=akeo-ie.20150623.gappssmtp.com; s=20150623;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-language:content-transfer-encoding;
	bh=3ZnItUUDBfHxbJaOfjTxXnucTI5fHjWF7UAJJWFm/mU=;
	b=IeIrzNHkHrCU5QmRP7doj72OnFKhjHMcsmQEpC99tYTsE93ylA39dZTWVdlvPgU6cq
	qJaSCasC4H9PHXrg0XXrk8kKKjFazI7rz6IRe9Sb4/ImHK7V7ujMgXIxFGCnKjG2y8CI
	k/W+1YxE5AnJcHOe/sKnDSEbBmp4H81+CeAAl+Y+tQlnN6bhjzjVyfUU5kR/sI2swSsB
	fE9yT1E9vG0fCScn0RztOtXFZpRGH/Ozp8AIcxE0geqkNfnUWIBYFhg2i2BGXa/mvJlL
	iUoFf5/lfyp2W16mBS+SrppezibJ7n9D4Ab+Rt3bAIH8V/wpDeFxwcEDLXJQgGQ+Ux2K
	v1uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-language
	:content-transfer-encoding;
	bh=3ZnItUUDBfHxbJaOfjTxXnucTI5fHjWF7UAJJWFm/mU=;
	b=Z0YWxahvcd0v2b+ced5pU2Ls6K6gSNPduqvfth9NmmqZEs24e7mv3AmrrMXUqARuQv
	yMEHdHpcxOzK4yBuMeLW2jeuMjRbk2IqQE8VZvz1cYFx6sCOWPtCwzxkyHkgHEHVDZJG
	s8Jz3jN6CCFNQCQ7bKneIXbOE9ThoAZ/Jv3RBA6ZouD6ll+6vgBFRG/qru4tcbLz0FaK
	F7gkVXwRwM4WwsS8v/iHqylXyDIcnUymJBzLsAdVlpEEixIiSBQDRKCyHoy1sGVAdXUu
	agWlx6EeyyT4hgb57gRbM6LDqmBjEheFox/N4skuJG/7TwJlrx76CNVtRUwkt9MT9c7e
	xNTQ==
X-Gm-Message-State: AElRT7HCMCG7w1IoIgd9PEpUdeZBFiEml2Fv3WBMgbvuuSnHMfojceMA
	gpIkzpEivE1VShtr8K+V4naqOZLPWZM=
X-Google-Smtp-Source: AG47ELuXreOjbb0uuxSZHBEaASoMeTYhXTr7fewM8LRBO3aYohE/ragLcvZF4rjEHBQHXhzT4lBnGw==
X-Received: by 10.80.174.249 with SMTP id f54mr10781244edd.72.1521405586815;
	Sun, 18 Mar 2018 13:39:46 -0700 (PDT)
Received: from [10.0.0.101] ([84.203.44.166])
	by smtp.googlemail.com with ESMTPSA id
	i34sm6925593edd.33.2018.03.18.13.39.45 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 18 Mar 2018 13:39:45 -0700 (PDT)
Subject: Re: [PATCH] F2FS support
To: grub-devel@gnu.org
References: <5123759.DvuYhMxLoT@lin-buo-ren-ssd480>
From: Pete Batard <pete@akeo.ie>
Message-ID: <51fc06be-e7d5-a8f1-3dc0-81173bf5578a@akeo.ie>
Date: Sun, 18 Mar 2018 20:39:45 +0000
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:52.0) Gecko/20100101
	Thunderbird/52.6.0
MIME-Version: 1.0
In-Reply-To: <5123759.DvuYhMxLoT@lin-buo-ren-ssd480>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-GB
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::234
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
X-List-Received-Date: Sun, 18 Mar 2018 20:39:53 -0000

+1 for F2FS integration, which I also requested a few months back and 
which I know has also been requested by other people before that.

While I understand that the GRUB project's priorities might be 
elsewhere, I'm just going to point out that I am growing a bit tired of 
having had to keep and maintain an additional patch for F2FS in my GRUB 
derived UEFI file system driver project 
(https://github.com/pbatard/efifs), for the past few years now, so I 
really hope F2FS support can be integrated soon.

Thank you,

/Pete

On 2018.03.17 09:08, 林博仁 wrote:
>> "F2FS (Flash-Friendly File System) is flash-friendly file system which was
>> merged into Linux kernel v3.8 in 2013.
>> <stripped>
> 
> Any update on this patch?  F2FS really help much on my system's performance on
> a dirt-cheap flash storage key.
> 
> 林博仁(Buo-ren, Lin)
> Buo.Ren.Lin@gmail.com
> 
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
> 


