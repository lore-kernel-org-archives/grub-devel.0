Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f3pgt-0005Ms-HX
	for mharc-grub-devel@gnu.org; Wed, 04 Apr 2018 17:11:35 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54639)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pete@akeo.ie>) id 1f3pgq-0005Lz-U8
	for grub-devel@gnu.org; Wed, 04 Apr 2018 17:11:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pete@akeo.ie>) id 1f3pgl-0000yw-SL
	for grub-devel@gnu.org; Wed, 04 Apr 2018 17:11:32 -0400
Received: from mail-wm0-x242.google.com ([2a00:1450:400c:c09::242]:36629)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <pete@akeo.ie>) id 1f3pgl-0000yb-LP
	for grub-devel@gnu.org; Wed, 04 Apr 2018 17:11:27 -0400
Received: by mail-wm0-x242.google.com with SMTP id x82so903260wmg.1
	for <grub-devel@gnu.org>; Wed, 04 Apr 2018 14:11:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=akeo-ie.20150623.gappssmtp.com; s=20150623;
	h=subject:to:cc:references:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-language:content-transfer-encoding;
	bh=USR+8QoCOddmEfbGcX/ZfbokyZj9IJMAY/cFQplOxFY=;
	b=KbJruiRFbEIPBKlB6G0sK1g8zKiTD6F1Yrvs775PTEdp9rhgMLHb9OrCGYhIqdybLI
	R9r9KzCWyqaR0crBvaHx7S32AbBwzM+v5sVAJzps28WYqm5q4Jq5EaLutpEY1I/kap8x
	TtiGCWPtzzgE/lY4MYK46MuJBJTJieNdjmbg/ofrPIRaciZ6Dcpk0DrYK+6rpFt49Op2
	KttaoPdPkZva5SHXYgrd2TFCN16qo0ylnlBz1mZrKY5blQkOIJ6giPSjl5d3L6J3q4TB
	s67+VjgIIK1hADiK0+Wb+OpF1FrAJkyNNFUlQ9JFAPbwXunFa1rOWt5D2UpXIPceoIea
	IwHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:cc:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-language
	:content-transfer-encoding;
	bh=USR+8QoCOddmEfbGcX/ZfbokyZj9IJMAY/cFQplOxFY=;
	b=kYg4aLwt8xFVkrbNA2DFKRA0LS5ONziOQfH4O7KFkBXFG+QTo8lWoeyWeDPqMpRCAc
	urUDVd2jjZe2XFHQ0MW3xXXo5Wm2fyLZUts5ugAaPM68H94spQSPEgvfLA7lkDelxAkm
	LBih6xzNKZZebCNAfehnp6Jl7pYUQYefNL9D/3X0PvuHzHM3bDqSKa6qZwhEb0oU51G/
	RtvwDy0Zt4kE9GKK8SUsNT0K6oYlwXYjpLBM3K9mB6OYGE8pRdoLCBOTRgcrdo/sPmzR
	EHtDJiBG3msK6lnERF9JUWx+002ExIW/dJi5orhYaAuVodbQ7UoXIu4o/iziUn0q9Dg/
	DHwQ==
X-Gm-Message-State: ALQs6tB7vIlJn2fsLILNVZmRjfjMj/xZEsVsQJA/mvc46ueQcfU6UAqj
	gC0QGXlmwW/ct/q7AxSBw41aD+5ZIDo=
X-Google-Smtp-Source: AIpwx4+a89sw7rpAAyyjfME3HpC7G5NA2EgedJ4ZK8ijNqnwFnIZ1Dfx733zkp0gzxW4CyNSRY2aKg==
X-Received: by 10.80.136.107 with SMTP id c40mr424667edc.231.1522876286130;
	Wed, 04 Apr 2018 14:11:26 -0700 (PDT)
Received: from [10.0.0.101] ([84.203.40.199])
	by smtp.googlemail.com with ESMTPSA id
	c56sm4110374eda.41.2018.04.04.14.11.24
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 04 Apr 2018 14:11:25 -0700 (PDT)
Subject: Re: [PATCH] F2FS support
To: Daniel Kiper <dkiper@net-space.pl>
Cc: arvidjaar@gmail.com, jaegeuk@kernel.org, phcoder@gmail.com,
	grub-devel@gnu.org
References: <76ef281d-68e7-6e0f-5607-ea6eb82c5949@akeo.ie>
	<20180328120452.GB31516@router-fw-old.local.net-space.pl>
	<a9f0a1a6-4dc2-bed2-0bd3-b613e1c0a857@akeo.ie>
	<20180404203747.GC1721@router-fw-old.local.net-space.pl>
From: Pete Batard <pete@akeo.ie>
Message-ID: <19bc0e1c-2449-0e1e-cf88-1eaca1186777@akeo.ie>
Date: Wed, 4 Apr 2018 22:11:24 +0100
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:52.0) Gecko/20100101
	Thunderbird/52.7.0
MIME-Version: 1.0
In-Reply-To: <20180404203747.GC1721@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-GB
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::242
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
X-List-Received-Date: Wed, 04 Apr 2018 21:11:34 -0000

On 2018.04.04 21:37, Daniel Kiper wrote:
> Thanks, LGTM +/- some nitpicks which I fix before committing.
> If there are no significant objections I will apply this patch
> in a week or so.

Thanks Daniel. Much appreciated.

Regards,

/Pete

