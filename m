Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dejGY-0005w8-SJ
	for mharc-grub-devel@gnu.org; Mon, 07 Aug 2017 10:44:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47171)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pete@akeo.ie>) id 1dejGT-0005vZ-1l
	for grub-devel@gnu.org; Mon, 07 Aug 2017 10:44:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pete@akeo.ie>) id 1dejGO-0001Qc-4b
	for grub-devel@gnu.org; Mon, 07 Aug 2017 10:44:17 -0400
Received: from mail-wm0-x22d.google.com ([2a00:1450:400c:c09::22d]:38865)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <pete@akeo.ie>) id 1dejGN-0001NE-Qa
	for grub-devel@gnu.org; Mon, 07 Aug 2017 10:44:12 -0400
Received: by mail-wm0-x22d.google.com with SMTP id m85so8859646wma.1
	for <grub-devel@gnu.org>; Mon, 07 Aug 2017 07:44:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=akeo-ie.20150623.gappssmtp.com; s=20150623;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-language:content-transfer-encoding;
	bh=FykDo0qYPwQt2tL5cxZAUwYicEwpmITgBAKzmDDPftI=;
	b=YNr4oMEc5xOgtiRAc4+gWWuIwMKj6I6X2lVUXkM9y9XZ4ARqc13bmk6SsK5AGRb3lR
	g1NdC9vxLDyuB1nJGJSIuwmDOHHpIPHfFNigDdEtipI9aBEJ6mBjug4P3opnbaco0m+z
	eq7ncknBuVJ9nppvmZqwYtFH14ngFKom3T2zf0DgoVdV4fSEP8O3pzNU5TI50r8Qxbsz
	NChYoEu8B3/Iil7E6p2Vt9r8mxqvvAWu8sup5/dLVs7db//uEhHi3At6YdbrPOkxNASj
	gDVqJsR0D72h0dK6Vm7nx6S2v7XkV0vjeQA+2vwm2qdeLIUBNLcoSB9RfezuzD8q8TgF
	jyZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-language
	:content-transfer-encoding;
	bh=FykDo0qYPwQt2tL5cxZAUwYicEwpmITgBAKzmDDPftI=;
	b=mNijuavIjwXl43KhFogdgI5MZEtXKxyDY3K0oqwx6KX3LZtGdEoMnnx9P19rMR8+Ev
	QvyxVYD6spLl6X83IaosBbphYUrxZ++8CnP1/3ORFnkgeW1PxyJGZoNheKQ2DyyJTMzZ
	Z79PGUB+qyBGU6//rqiWxyoQ28SphYT7t0hxq4CXSiMDtgQdgNBLn+oks9Uz3UqxV2HR
	1Nz962ulMH4hu86ANV7ki17LdWJi6JPApw/QCIVjRck9ZbOZtI4lUdRsNzMBnctQRH18
	5v91MO42gnMpIxKskGf+plKMs2gguFUx1BSAvGj7D0iSPGhLHGf68WVsgHJBsL/YUlKV
	jv7Q==
X-Gm-Message-State: AHYfb5jGjDJhemKfMRhBhjp2KAXwezqfoqZqvdGH876Sdp1L1E/OuuVE
	h8Z/9dlI7ENGRAU/DNGvrw==
X-Received: by 10.80.226.67 with SMTP id o3mr1176054edl.65.1502117048839;
	Mon, 07 Aug 2017 07:44:08 -0700 (PDT)
Received: from [10.0.0.101] ([84.203.43.41])
	by smtp.googlemail.com with ESMTPSA id
	g44sm1286043edc.27.2017.08.07.07.44.08 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 07 Aug 2017 07:44:08 -0700 (PDT)
Subject: Re: [PATCH 1/3] zfs: remove size_t typedef and use grub_size_t instead
To: grub-devel@gnu.org
References: <b0c77d12-f330-2a68-d52c-ed204191c907@akeo.ie>
	<CAEaD8JPQ35ceXNFCEeRLaAuZc9trG=DnB3oWTXGieQbBy7ifrA@mail.gmail.com>
From: Pete Batard <pete@akeo.ie>
Message-ID: <e6ddc5a5-34c4-5950-3a02-de7a5c16182b@akeo.ie>
Date: Mon, 7 Aug 2017 15:44:07 +0100
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:52.0) Gecko/20100101
	Thunderbird/52.2.1
MIME-Version: 1.0
In-Reply-To: <CAEaD8JPQ35ceXNFCEeRLaAuZc9trG=DnB3oWTXGieQbBy7ifrA@mail.gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-GB
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::22d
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
X-List-Received-Date: Mon, 07 Aug 2017 14:44:22 -0000

Thanks. I'll submit a v2 for 2 & 3 shortly, as per your comments.

Regards,

/Pete

On 2017.08.07 15:26, Vladimir 'phcoder' Serbinenko wrote:
> Committed, thanks
> 
> Le Thu, Aug 3, 2017 à 6:12 PM, Pete Batard <pete@akeo.ie 
> <mailto:pete@akeo.ie>> a écrit :
> 
>     Regards,
> 
>     /Pete
>     _______________________________________________
>     Grub-devel mailing list
>     Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
>     https://lists.gnu.org/mailman/listinfo/grub-devel
> 
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
> 


