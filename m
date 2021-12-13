Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mwmKf-0008B1-Jm
	for mharc-grub-devel@gnu.org; Mon, 13 Dec 2021 09:29:37 -0500
Received: from eggs.gnu.org ([209.51.188.92]:43092)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhouzilong@uniontech.com>)
 id 1mwmKd-00086W-RZ
 for Grub-devel@gnu.org; Mon, 13 Dec 2021 09:29:35 -0500
Received: from smtpbgeu2.qq.com ([18.194.254.142]:49935)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhouzilong@uniontech.com>)
 id 1mwmKT-0005Ri-Nv
 for Grub-devel@gnu.org; Mon, 13 Dec 2021 09:29:34 -0500
X-QQ-mid: bizesmtp37t1639405750t0pd8kv5
Received: from localhost.localdomain (unknown [111.172.192.210])
 by esmtp6.qq.com (ESMTP) with 
 id ; Mon, 13 Dec 2021 22:29:09 +0800 (CST)
X-QQ-SSF: 01400000002000D0E000000H0000000
X-QQ-FEAT: /38I06TeVDuYxtObqzyvbtnueuZbMFZGKKWlY76dpJ7S5DpUfjWz2XLDauD5s
 5HA56wmlBaEMv9au7KplN7s7ACimUXR/OogD/GBcbyVsTnQzcSZvrS2zUa3Cw4EuMWTr7A9
 FDosyJU2zQTU3Ye1t9MvUj8vomdhb69ymgFaSRuyTZYhUSQeIBaP/P61Oz1M0qxYYNVCy7M
 6Swf36PdtT2V/7RD1l/9oK6lZ1tcanpIZv8ZJvHwz5hqwCrMwL9RR6ZlKU82BdziNL07Hyy
 cMS45fR9dICmETF1fNYsFVM47fGNYZUR5vtZZKabgBwDV+HYgALPgme5BdcmLb+Ixs87tlU
 LZMOw8aPBQ8ExbjuEz6tevsfjTkBnwt9b+cGniP
X-QQ-GoodBg: 2
From: zhouzilong <zhouzilong@uniontech.com>
To: Grub-devel@gnu.org
Cc: zhouzilong@uniontech.com
Subject: Re: [PATCH] Fix authentication not working in multi-level menus
Date: Mon, 13 Dec 2021 22:29:09 +0800
Message-Id: <20211213142909.29987-1-zhouzilong@uniontech.com>
X-Mailer: git-send-email 2.20.1
In-Reply-To: <CAEaD8JMe+je72msY2G973EseHbb3jdWP_XJV_LbScVZxvoujzg@mail.gmail.com>
References: <CAEaD8JMe+je72msY2G973EseHbb3jdWP_XJV_LbScVZxvoujzg@mail.gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: bizesmtp:uniontech.com:qybgforeign:qybgforeign6
X-QQ-Bgrelay: 1
Received-SPF: pass client-ip=18.194.254.142;
 envelope-from=zhouzilong@uniontech.com; helo=smtpbgeu2.qq.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 13 Dec 2021 14:29:36 -0000

Thanks for the tip, it is true that variables can be saved via "export superusers". However, 
when the user switches from a sub-menu to a parent menu via "ESC",authentication is still 
required, and I don't think authentication should be performed when returning to the parent 
menu (unless one returns to the GRUB shell). I will re-propose a patch to fix this issue.

zhouzilong



