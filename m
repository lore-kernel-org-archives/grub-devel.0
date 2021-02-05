Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1l7wut-0006VV-Up
	for mharc-grub-devel@gnu.org; Fri, 05 Feb 2021 03:56:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:56724)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ml.lawnick@gmx.de>) id 1l7wut-0006VL-7k
 for grub-devel@gnu.org; Fri, 05 Feb 2021 03:56:39 -0500
Received: from mout.gmx.net ([212.227.15.19]:44393)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ml.lawnick@gmx.de>) id 1l7wun-0005zL-JB
 for grub-devel@gnu.org; Fri, 05 Feb 2021 03:56:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1612515389;
 bh=rfhmwn/b/nt+U/IEJxhNEDqG0osA+n5H0Iiw1OZpcUw=;
 h=X-UI-Sender-Class:Subject:From:To:Reply-To:References:Date:
 In-Reply-To;
 b=B+rGvzfvEU5aLM2QdeMomoheJCVYTWdEirv4yY+zf9pDRplbGC++EhII6YDchxQzK
 Yq3q10kB6ZsqmDCX0AycXz8h2fGR9OrELisX1TdUtq5jE82OhuJRlBDEtg2pHD3aTt
 jU6dX0ecTxwbh4lTXR8IZ9jeJKfsZBTMovpazv0c=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [172.30.9.8] ([131.228.32.168]) by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MLR1V-1lPtZW23Pv-00IQnC for
 <grub-devel@gnu.org>; Fri, 05 Feb 2021 09:56:29 +0100
Subject: Re: [PATCH 1/2] efi: SPI NOR flash support
From: Michael Lawnick <ml.lawnick@gmx.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
References: <fc83daf2-f8ef-29ec-bad2-478b9225f0ff@gmx.de>
Message-ID: <1b700eb7-ce22-d9e0-8881-c3e09d91c575@gmx.de>
Date: Fri, 5 Feb 2021 09:56:28 +0100
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:78.0) Gecko/20100101
 Thunderbird/78.7.0
MIME-Version: 1.0
In-Reply-To: <fc83daf2-f8ef-29ec-bad2-478b9225f0ff@gmx.de>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K1:gUsjbNdnWBkIqYAJcRfelcYI2X0T9D7YaBzTkq2rcDvJMLxQPxO
 enBRqyfUuZN6BF6OBUeEuDraQDPbiILSCLceX3O89wikAcyD9QnjMZDujtySi4ppsWBuPji
 hLQjkvrFXTd2SAykMlTHlNJ9yBBN2eYnjDOAJilSrQlRrF15D+XFron5MK5Iijj16VmqjHz
 YKvNsaFKmGykdCoAjMYGg==
X-UI-Out-Filterresults: notjunk:1;V03:K0:+pzjzpFF+ms=:C/VUUiuKP9CgIYzSfoVW4E
 thQEPTDEs2c2DhfujZo6i3tjOQx1jRqDZrXHgR7DrWrXHwQ+kwO0eF1rrFGl9dvmIJS/hcLbk
 aZ7plOWVUAD41LLb5nxvxzh550MJnGMJbJH2h/j+oS0//1rQrtHA23/gykThUqR5P6JtLTxuU
 Sony5ZVpvC83eguo85AK3kylPD0MO4cahiWJdLxcaC7j7O05v4hUR/o0w7E6rsxGAnN1zuE1e
 zni7+5CbAJbdSWBOmBKHf5rpKEFPEc+kMk67R0woI45AViy4Ih4uJQ5anmTlpKuOUhydxYD5l
 rcVB8WcxcUihS7tSIse6p8NvFDLL/TfAdOWiZc6FRznZVNUriy3PqRpDdRD4uSxz7iQidbGDr
 5l9Ae/plljYO3TjxytzdWx94nDHY1PprsdGaXr5Zh1OJ7AhJqGowJ6WgcjJxJQDbD9u24a+EQ
 JTp6dfaF0MBfw9Yq97j4dFVrh40dsky2GvemwH4Hn+d/Gbfc2qAbgMrOv980t6aKvWKk5WvmB
 nCO3ySRR2iWgXmlj9j5npNbNTFo/jkRICeZiVqsHv9qdtLxcuv9iIELIUWuARnoZmKH8gvkZN
 bsueJYtFWXeFCr14YF82lziecoVTIWFu/ZbFCVhfM2QdkfXdBiUa7n6pSK1dCKgDlyChOyH8R
 /i0QJIHqh8hrDt8uQCrP60Sc0TR+R7kdFpvGZ1HNe5uX036xl2PVdGxhIQik59wR7xf/iUyyd
 QT8hRQq4hlQB6RRgSBTLzohog/RA4MQ/3qONoOsm0S6H8CZAMh3wtEaTz0VSBCJbB2sCTTE5Y
 JrtcT8vWsRkh0XX7HKNXk1RWDX5DVc5wD5FHgYF/E6qZrotmWCN7CZXQLXC6/L7bpH0nr5oj+
 TB9T7Z5iHZNfJZCZmtUA==
Received-SPF: pass client-ip=212.227.15.19; envelope-from=ml.lawnick@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, FREEMAIL_FROM=0.001, NICE_REPLY_A=-0.182,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 05 Feb 2021 08:56:39 -0000

I introduced a bug by blindly copying header from unverified source.
Version 2 following

