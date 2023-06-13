Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q95Z2-0005bl-GD
	for mharc-grub-devel@gnu.org; Tue, 13 Jun 2023 11:04:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <didier@slint.fr>) id 1q95Yw-0005Bt-Eg
 for grub-devel@gnu.org; Tue, 13 Jun 2023 11:04:02 -0400
Received: from darkstar.slint.fr ([172.105.89.79])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <didier@slint.fr>) id 1q95Yu-0000H2-4I
 for grub-devel@gnu.org; Tue, 13 Jun 2023 11:04:02 -0400
Received: from [192.168.0.12] (unknown [88.176.55.76])
 by darkstar.slint.fr (Postfix) with ESMTPSA id 3659FE719A
 for <grub-devel@gnu.org>; Tue, 13 Jun 2023 15:46:49 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=slint.fr; s=default;
 t=1686664009; bh=BMOjvoE4f81LAe/kVh46Q8nCYeXCImjfm5kz+TzMbIQ=;
 h=Date:Subject:To:References:From:In-Reply-To:From;
 b=Nxmk780DOH7Ult4l4+aWrC2PIZkG2PP5ttRkVEGLQybvTG2nBUwuTf0apVATIv04G
 i0OFIu3rHihUpH61LUdm6eKRlal9sr6gl82m63KghBiEW75lY4yXKw5nD/EdkLhdM5
 ZIoOEvH03gIEY0iI07Bk4uT27c/7OtShCUOTbMZu/JIuZ84ApMVoNiNxTwjVT5Q8lU
 RutogyV5t6j1OiI7ddYYuzCnd15vKEe+MTUsjIZsCYRi/ugU97Zfjf7StXnb/gO49k
 serSkl5qiyupkhnlDqq9+yUtBpr0vDN38DAqSIWMDVRGXt1tzb35sRSWgQzbhNW57o
 FuVTlspDdNAyA==
Message-ID: <fb8a9f6d-e50c-dc47-fcd8-5333575f83a7@slint.fr>
Date: Tue, 13 Jun 2023 16:49:24 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.11.2
Subject: Re: [PATCH v2 0/5] loongarch: add relaxation support
To: grub-devel@gnu.org
References: <20230607073456.32648-1-wuxiaotian@loongson.cn>
 <766b31b261723f18adf89a3ac4aca28237a2020b.camel@xry111.site>
 <9a692f9e93330fa23be636dc2f4bb625367ba91b.camel@loongson.cn>
 <757c7640-e39d-112e-526b-0630458587b2@xen0n.name>
 <df5c78208becda9e7f7153d54d5c1c7ced923610.camel@xry111.site>
 <20230612132941.fiov2i7olijnaolx@tomti.i.net-space.pl>
Content-Language: en-US
From: Didier Spaier <didier@slint.fr>
In-Reply-To: <20230612132941.fiov2i7olijnaolx@tomti.i.net-space.pl>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.105.89.79; envelope-from=didier@slint.fr;
 helo=darkstar.slint.fr
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, NICE_REPLY_A=-0.098, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 13 Jun 2023 15:04:03 -0000


Le 12/06/2023 à 15:29, Daniel Kiper a écrit :
> I am going to do code freeze this week...

Will the Argon2i and Argon2id key derival functions be supported in the new
release? I have not be able to find a commit about that, maybe I missed it?

