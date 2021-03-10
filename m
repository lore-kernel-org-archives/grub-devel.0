Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lK3vP-0001og-Lw
	for mharc-grub-devel@gnu.org; Wed, 10 Mar 2021 13:51:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:37294)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <didier@slint.fr>) id 1lK3vO-0001oU-8l
 for grub-devel@gnu.org; Wed, 10 Mar 2021 13:51:14 -0500
Received: from darkstar.slint.fr ([172.105.89.79]:38596)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <didier@slint.fr>) id 1lK3vM-0000DR-9C
 for grub-devel@gnu.org; Wed, 10 Mar 2021 13:51:14 -0500
Received: from darkstar.example.slint
 (men75-h08-176-172-247-100.dsl.sta.abo.bbox.fr [176.172.247.100])
 by darkstar.slint.fr (Postfix) with ESMTPSA id 82CB5BE497
 for <grub-devel@gnu.org>; Wed, 10 Mar 2021 18:49:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=slint.fr; s=default;
 t=1615398594; bh=ZAO8s2ktj8TWniEAVOG7aY3f9aKWurm66d7E7FlAn5A=;
 h=Subject:To:References:From:Date:In-Reply-To:From;
 b=IF12qUVXVL6jK2NSCjeUhZldEVDj1FlFMFCmrfkFw5xfxF0VbmHqv8OlVlzjeeemX
 l8jkRlK+uVUEhuhDfDhlmcfbiPF+ZA6ycKAmuQxTe2GQMcnTx5G+IU+82YcGmwH6Fs
 OjOHkH++8gyHW3XSYGYTpYDCG/oWl6ywgL246P8hKC5biOyjIPKR2VMw5FxhGHPnB3
 b+RORsQzMmt4eRF2NbngDxU96Ld9TGxYxTFpGYsTq+wo+SwmdLZH80k/h3/fSaVmgX
 +WlSgFcAHrQkR+b19keHk0V90EJ0lFIfIqjlRODJHJlLy6/V0kqy3svaxkFcT+/UfY
 4lOnVINhttOqw==
Subject: Re: IS: 2.06-rc1 cut... WAS: Re: [PATCH v2] Add chainloaded image as
 shim's verifiable object
To: grub-devel@gnu.org
References: <20210305134853.32586-1-mchang@suse.com>
 <20210309161822.bokjfdo6jjilqxfx@tomti.i.net-space.pl>
 <20210310035647.GA6796@mercury>
 <20210310160631.quwlvne2b2wkcadr@tomti.i.net-space.pl>
From: Didier Spaier <didier@slint.fr>
Message-ID: <df4580a6-e78e-7b03-ae4a-5d25b49ae886@slint.fr>
Date: Wed, 10 Mar 2021 19:50:05 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.12.0
MIME-Version: 1.0
In-Reply-To: <20210310160631.quwlvne2b2wkcadr@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.105.89.79; envelope-from=didier@slint.fr;
 helo=darkstar.slint.fr
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, NICE_REPLY_A=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 10 Mar 2021 18:51:14 -0000

Le 10/03/2021 à 17:06, Daniel Kiper a écrit :
> I have just pushed it together with other fixes and cleanups from the
> grub-devel. If you can see something important missing drop me a line
> immediately. Now I am working on 2.06-rc1 cut. If nothing blows up expect
> it tomorrow or on Friday...

A least the disable-os-probing stuff works as expected, as far as I can
tell.

Didier

