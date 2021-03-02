Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lHCuR-0004U9-JW
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 16:50:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:32846)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <didier@slint.fr>) id 1lHCuP-0004QE-9E
 for grub-devel@gnu.org; Tue, 02 Mar 2021 16:50:25 -0500
Received: from darkstar.slint.fr ([172.105.89.79]:35970)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <didier@slint.fr>) id 1lHCuJ-0008P7-AV
 for grub-devel@gnu.org; Tue, 02 Mar 2021 16:50:25 -0500
Received: from darkstar.example.slint
 (men75-h08-176-172-247-100.dsl.sta.abo.bbox.fr [176.172.247.100])
 by darkstar.slint.fr (Postfix) with ESMTPSA id 76D81BE497
 for <grub-devel@gnu.org>; Tue,  2 Mar 2021 21:49:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=slint.fr; s=default;
 t=1614718143; bh=Mg1uA6J6oOgSDNpsKCY6Q7JXZ5xuq2Y6R6ybGCpDduY=;
 h=Subject:To:References:From:Date:In-Reply-To:From;
 b=xqHmMvMXCMV0+UI0ilq7Dgt5y+1nRtPuTgBapXjt2pgoEaVZYKsJbEahj9Br4MLai
 QSGg1MEwuM5GUiI4EV606qdbrSfaR9TkJanP/fAPzOBevN+WwMIs2c4LTN7ZkaEkJl
 qsXBtuLa8bAFOpwzd0X/e4xN+ye0q0uVsMq991y8xEsCLAigILQelUuBL0iOG6BRM3
 24KJyB36cwUs61mRHBgAxeeACX0aH+hgYlHn8YWjS1oIJZpPkiUxOMU6eYiHE4ytQq
 SOJYz4dEQnFQQwUGp7Hg9Ygz2uz4vDos5ugqD/gU+9AXmjKbv/b3RXKu57a6TxYk8c
 yJnzn94vX4a/g==
Subject: Re: [SECURITY PATCH 116/117] templates: Disable the os-prober by
 default
To: grub-devel@gnu.org
References: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
 <20210302180204.23887-116-daniel.kiper@oracle.com>
From: Didier Spaier <didier@slint.fr>
Message-ID: <8c50d25f-b30a-9307-0777-b0e04adc934f@slint.fr>
Date: Tue, 2 Mar 2021 22:49:16 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.12.0
MIME-Version: 1.0
In-Reply-To: <20210302180204.23887-116-daniel.kiper@oracle.com>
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
X-List-Received-Date: Tue, 02 Mar 2021 21:50:25 -0000

Le 02/03/2021 à 19:02, Daniel Kiper a écrit :
> From: Alex Burmashev <alexander.burmashev@oracle.com>
> diff --git a/util/grub.d/30_os-prober.in b/util/grub.d/30_os-prober.in
> index 1b91c102f..80685b15f 100644
> --- a/util/grub.d/30_os-prober.in
> +++ b/util/grub.d/30_os-prober.in
> @@ -26,7 +26,8 @@ export TEXTDOMAINDIR="@localedir@"
>   
>   . "$pkgdatadir/grub-mkconfig_lib"
>   
> -if [ "x${GRUB_DISABLE_OS_PROBER}" = "xtrue" ]; then
> +if [ "x${GRUB_DISABLE_OS_PROBER}" = "xfalse" ]; then
> +  gettext_printf "os-prober will not be executed to detect other bootable partitions.\nSystems on them will not be added to the GRUB boot configuration.\nCheck GRUB_DISABLE_OS_PROBER documentation entry.\n"
>     exit 0
>   fi

This is confusing: now to get boot entries from os-prober one have to
set:
GRUB_DISABLE_OS_PROBER=true
in /etc/default/grub.

Either revert that, or (better, in my opinion) label the variable
GRUB_ENABLE_OS_PROBER and set it to false by default.

Tested from grub pulled from git master with all patches committed.

Best regards,
Didier

