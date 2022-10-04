Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ofkAV-00047Z-0K
	for mharc-grub-devel@gnu.org; Tue, 04 Oct 2022 11:49:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56288)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <didier@slint.fr>) id 1ofkAH-0003zv-7s
 for grub-devel@gnu.org; Tue, 04 Oct 2022 11:49:01 -0400
Received: from darkstar.slint.fr ([172.105.89.79]:47388)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <didier@slint.fr>) id 1ofkAF-0003Ij-8q
 for grub-devel@gnu.org; Tue, 04 Oct 2022 11:49:00 -0400
Received: from [192.168.1.25] (men75-h08-176-172-247-100.dsl.sta.abo.bbox.fr
 [176.172.247.100])
 by darkstar.slint.fr (Postfix) with ESMTPSA id C193624455
 for <grub-devel@gnu.org>; Tue,  4 Oct 2022 16:45:52 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=slint.fr; s=default;
 t=1664894752; bh=LKQ0LgI/7B2L6meXfuZKRph8hUIwTWoP5bpjUifzq4E=;
 h=Date:Subject:To:References:From:In-Reply-To:From;
 b=YxcJWhY5uIGkSnHfeUYMz0nLBbGrB5J8fc1rYzCYe4lJeRrmiOcukKb/dZlMROjzs
 Bs1gRbTU8Xs2ovR93slyyN0bp0QIYrtwHOxL89megmsTy8Klv3pE9vXt8lTL1DVYBN
 T1zLY7R4hVgfHQGIuvMG7vaTEarRZzYCAYvkLRudFzIxSDK7IqqBDr0/OqhJb4Bxjq
 0LJUc9tNB7PmaKzM5GwrDL97LZ32SmmaCwQIENAn63GcSfyuhf8Zwejw8ZyTZ0K0KH
 Yf8cLf+6nEOYG6x3ZJXmkEK0qzUzFigvzIrOKT6t7opGiUGZrwD9sH7VI3N/5iyqZ0
 WvHXnm5kqn0bw==
Message-ID: <94dc1753-a28f-6b94-91cf-15d71a886819@slint.fr>
Date: Tue, 4 Oct 2022 17:48:52 +0000
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.3.1
Subject: Re: Automatically detecting empty configuration variables
Content-Language: en-US
To: grub-devel@gnu.org
References: <CAHJvkbvDwOgicxpz95Hemii3Vrerz5p+Vi==0pwzj65TA88Ttw@mail.gmail.com>
From: Didier Spaier <didier@slint.fr>
In-Reply-To: <CAHJvkbvDwOgicxpz95Hemii3Vrerz5p+Vi==0pwzj65TA88Ttw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.105.89.79; envelope-from=didier@slint.fr;
 helo=darkstar.slint.fr
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, NICE_REPLY_A=-2.449, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 04 Oct 2022 15:49:02 -0000

Le 04/10/2022 à 13:28, Alberto Salvia Novella a écrit :
> Greetings boyos!
> 
> I have developed a grub configuration file that, instead of asking the user
> manually setting all the grub variables, it figures them out by itself
> automatically.
> 
> The file looks like this:
> https://pastebin.com/CUGHnckJ <https://pastebin.com/CUGHnckJ>
> 
> I was wondering if that logic could be included in GRUB C code itself. As if the
> configuration file misses a variable, GRUB assumes the variable shall be guessed
> automatically as in that config file.
> 
> If you agree with this change, I can summit a patch.

Hi Alberto,

speaking as a packager and a Linux distribution maintainer, I do not agree with
such a change:
1) I would not make an assumption like "if os-prober is installed, there are
several OS" nor that os-prober should be enabled in that case.
2) More generally it is to the package maintainer or local admin what to include
 by default in /etc/default/grub and up to the user to customize it.
3) In case a distribution does not include grub, I would expect a user wanting
to install it to read "info grub" and edit /etc/default grub as he or she sees fit.

Best regards,
Didier

