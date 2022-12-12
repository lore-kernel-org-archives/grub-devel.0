Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p4WQd-00013s-OG
	for mharc-grub-devel@gnu.org; Sun, 11 Dec 2022 19:12:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <steve@einval.com>) id 1p4WQc-00013i-Kp
 for grub-devel@gnu.org; Sun, 11 Dec 2022 19:12:18 -0500
Received: from cheddar.halon.org.uk ([93.93.131.118])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <steve@einval.com>) id 1p4WQa-00032R-OF
 for grub-devel@gnu.org; Sun, 11 Dec 2022 19:12:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=einval.com; 
 s=default;
 h=In-Reply-To:Content-Transfer-Encoding:Content-Type:MIME-Version
 :References:Message-ID:Subject:Cc:To:From:Date:From:Reply-To:Subject:
 Content-ID:Content-Description:X-Debbugs-Cc;
 bh=9wLZvx3u+j1olhcJ4xN8fG++bYNpeGcb44sdlesIW+g=; b=FqdSGBXDY+0kHZkNn6w+Tys/lt
 t71TJqSKjeeJhSsZM9O0s4R4Pwc9s0w4lAMv69nFcVeT1pmd6AOrMzMd/xCwcxx0Kz/7oznSLeIcm
 7XBtjf5iBaZTQYTVqjyNw0R8rMr5JnGqk0IB/dWiyyCHOPjezXMq9/zlPisDn66JD+42t59n3+7DA
 f7jT3Oq9plu1weIlXTvBQ4ASRb1R0Z05U7lH2qHw9g/Aq1FMu10GZRrq5oC/FuOWWGMw4ZSMekyhH
 nXg4yDnh/wxokRa8iQhf780Ja3FfZcJuh3nbv2ZT2obKdmyqOjbFwf1yndR5zC8z2ewmnBi1lTzKP
 fARxHC8A==;
Received: from bsmtp by cheddar.halon.org.uk with local-bsmtp (Exim 4.92)
 (envelope-from <steve@einval.com>)
 id 1p4WQT-0003S2-Kd; Mon, 12 Dec 2022 00:12:09 +0000
Received: from steve by tack.einval.org with local (Exim 4.94.2)
 (envelope-from <steve@einval.com>)
 id 1p4WQC-00DKgL-Aa; Mon, 12 Dec 2022 00:11:52 +0000
Date: Mon, 12 Dec 2022 00:11:52 +0000
From: Steve McIntyre <steve@einval.com>
To: =?utf-8?B?0L/RgNC+0LPRgNCw0LzQvNC40YHRgiDQvdC10LrRgtC+?=
 <programmer11180@programist.ru>
Cc: dja@axtens.net, grub-devel@gnu.org, 1021846@bugs.debian.org,
 sudhakar@linux.ibm.com, list@eworm.de, rharwood@redhat.com
Subject: Re: [programmer11180@programist.ru: Bug#1021846: grub-install is
 broken since 2.06-3: error: unknown filesystem]
Message-ID: <20221212001152.GK4132468@tack.einval.com>
References: <134361670647247@75kgpxz2ulrlc6px.sas.yp-c.yandex.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <134361670647247@75kgpxz2ulrlc6px.sas.yp-c.yandex.net>
X-attached: unknown
User-Agent: Mutt/1.10.1 (2018-07-13)
Received-SPF: pass client-ip=93.93.131.118; envelope-from=steve@einval.com;
 helo=cheddar.halon.org.uk
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 12 Dec 2022 00:12:18 -0000

On Sat, Dec 10, 2022 at 07:40:47AM +0300, программист некто wrote:
>Hello. Sorry for long wait.
>
>>программист некто: could you please try these changes and report back?
>
>I tried the first patch with grub 2.06-7. Result: grub-install works without error.

Cool, thanks for confirming!

-- 
Steve McIntyre, Cambridge, UK.                                steve@einval.com
"Since phone messaging became popular, the young generation has lost the
 ability to read or write anything that is longer than one hundred and sixty
 characters."  -- Ignatios Souvatzis


