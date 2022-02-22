Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nMXMy-00007E-Su
	for mharc-grub-devel@gnu.org; Tue, 22 Feb 2022 10:46:28 -0500
Received: from eggs.gnu.org ([209.51.188.92]:53892)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sean@geanix.com>) id 1nMWtl-0002Vi-6k
 for grub-devel@gnu.org; Tue, 22 Feb 2022 10:16:21 -0500
Received: from first.geanix.com ([116.203.34.67]:57998)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sean@geanix.com>) id 1nMWti-0003Zr-HS
 for grub-devel@gnu.org; Tue, 22 Feb 2022 10:16:16 -0500
Received: from [IPV6:2a06:4004:10df:1:b9c8:725f:be0f:d603] (_gateway
 [172.25.0.1])
 by first.geanix.com (Postfix) with ESMTPSA id 95697129ADB;
 Tue, 22 Feb 2022 15:16:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=geanix.com; s=first;
 t=1645542969; bh=TdkkmB1IBkSQ2AkigpLczCD3h036C/LXku/5ZkSkWzo=;
 h=Date:To:References:Subject:Reply-To:From:In-Reply-To;
 b=IivSHif4SQhvMOEaF7Ek5Gnwaac1FH55fwKUSUCgwDPiNfdqMXjnq9EIQcP1dnpgY
 bk4h59wZEmq+HzXUp9y6PzM9M05atOWe6z9ey5yOJNbZa1Yn5COSbuedtFRu1yA2P7
 ciOIxEizugWUyKfEGFQrDJnkMrIt5sTtFGbJxGZn/yjzDRzYZ0iTPTinob8Mf7/pbD
 PwrkcEnAgRPIkHzURIIFsev/7CIYKxI2HfgZSTJ/Yl2EEn9c5RkHcx9HPoX3nhYFdT
 dt/24uKv6Rz6RtK1wGS1+M5OrNV+xQOYGNj2S9k8REMV92QQqWfb6CVnchJYK3JR82
 rEk0koOeu76mw==
Message-ID: <ba5a04aa-0dd6-a732-6b0c-f684a1bbc48b@geanix.com>
Date: Tue, 22 Feb 2022 16:16:09 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:91.0)
 Gecko/20100101 Thunderbird/91.6.0
To: dwagenknecht@emlix.com, grub-devel@gnu.org
References: <09c73ba961ad1574f6fe061c441ab9f59389ec91.camel@emlix.com>
Subject: Re: [PATCH] search: Support searching for GPT partition label with
 --part-label
Reply-To: 09c73ba961ad1574f6fe061c441ab9f59389ec91.camel@emlix.com
From: Sean Nyekjaer <sean@geanix.com>
In-Reply-To: <09c73ba961ad1574f6fe061c441ab9f59389ec91.camel@emlix.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=116.203.34.67; envelope-from=sean@geanix.com;
 helo=first.geanix.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 22 Feb 2022 10:46:27 -0500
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
X-List-Received-Date: Tue, 22 Feb 2022 15:16:22 -0000

Hi,

I have rebased this to grub-2.06.

Still seems to function, any plans to apply this?

/Sean

