Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bMStw-0000zi-7R
	for mharc-grub-devel@gnu.org; Mon, 11 Jul 2016 00:33:00 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54199)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bMStu-0000zb-JN
	for grub-devel@gnu.org; Mon, 11 Jul 2016 00:32:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bMStq-0005is-BE
	for grub-devel@gnu.org; Mon, 11 Jul 2016 00:32:57 -0400
Received: from mail-lf0-x22a.google.com ([2a00:1450:4010:c07::22a]:35387)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bMStq-0005io-34
	for grub-devel@gnu.org; Mon, 11 Jul 2016 00:32:54 -0400
Received: by mail-lf0-x22a.google.com with SMTP id f93so10240732lfi.2
	for <grub-devel@gnu.org>; Sun, 10 Jul 2016 21:32:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=yU3aLqRPF7y0CtDAMnIte5Uvmb+25OAZ1b6YgxupwL0=;
	b=b37xF+epYmVHptKE9UK2uITP3kA4q4J/KbAemraq+/ey40kj8P2fRHkjT03Oy53hTq
	1vKCirhP9ZRUudgPnW60sLm2+kfKX2sZDVKbDCrdLMBiB/kSFtDWTNMRUr35gkSCrRfl
	m6D167JqB1kVXxCYiIdbrSn/zzLn8cq3MQZwT8/K4uYkMgzkBTVnkIRv1RSDO75lO59s
	snrDSZatT/LerjRCTBvYBbNprpjpR5r9O2bQO1Sw26lGUnX86HuKUfXGAIDhxplRA3gE
	GcQZkfWlHLI7m6njV4s3v0Ho5yE8MAC3ke2Pa7BSqjuM5b6KquYSP0h278p7MpojASml
	Fm5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=yU3aLqRPF7y0CtDAMnIte5Uvmb+25OAZ1b6YgxupwL0=;
	b=CY1V18Rf4Dcg/DF/Vc+btpT0ftFSs5jejEffIKkHOtkmcvoLvF+hFHPawnw1yAfOgQ
	rXuDwBMVwbBOFRUokmRv9jNNuWeyuUZRF1QTYm343E4SBvGYDuIzPPesLEpMoFR+7wxk
	AUpxvRNRig+k3/byNRWLVusiuAO7GhTutoXFcremaoDUvuTOkhY7nkw+W9jdVfB1qjeR
	QhC4vtSsgBOWjTfaYO+wBrswaoXsyZUvFos5qVnG1VhOkEdBnG33qy9EeE9YBFEQVcrg
	+oVTzVEsSL3q9KWGFoabOjB9QpFLFL/tLRPSmFToRdRWfCAh2BxOdazSZlIjeziKdYxX
	SniQ==
X-Gm-Message-State: ALyK8tJm3bq6a7R1Z+khokuNBBGGdxBEako2gsNR3G/R7Q34DFBXN9JXv2zxRALKPvjtFA==
X-Received: by 10.25.215.196 with SMTP id q65mr3774791lfi.98.1468211573314;
	Sun, 10 Jul 2016 21:32:53 -0700 (PDT)
Received: from [192.168.1.44] (ppp109-252-91-231.pppoe.spdop.ru.
	[109.252.91.231]) by smtp.gmail.com with ESMTPSA id
	r132sm10688616lfr.17.2016.07.10.21.32.51
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 10 Jul 2016 21:32:52 -0700 (PDT)
Subject: Re: GRUB does not work when sb_meta_uuid is set on XFSv5
To: Marcos Mello <marcosfrm@outlook.com>,
	The development of GNU GRUB <grub-devel@gnu.org>, "jack@suse.cz"
	<jack@suse.cz>
References: <BY2PR19MB0165BAFD20FAC56A4A0A04C9A43A0@BY2PR19MB0165.namprd19.prod.outlook.com>
	<578009E2.3040606@gmail.com> <57821983.1070907@gmail.com>
	<BY2PR19MB016513A767720F7A54E3055FA43E0@BY2PR19MB0165.namprd19.prod.outlook.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <57832173.2040800@gmail.com>
Date: Mon, 11 Jul 2016 07:32:51 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.8.0
MIME-Version: 1.0
In-Reply-To: <BY2PR19MB016513A767720F7A54E3055FA43E0@BY2PR19MB0165.namprd19.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::22a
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
X-List-Received-Date: Mon, 11 Jul 2016 04:32:59 -0000

10.07.2016 22:15, Marcos Mello пишет:
>>  @Marcos could you test this patch? Works for me.
> 
> It works here too. Thanks.
> 
> https://paste.fedoraproject.org/389736/
> 
Does it also works at boot time (i.e. any issues in accessing this
filesystem)?

