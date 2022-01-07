Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1n5kod-0003Rd-S2
	for mharc-grub-devel@gnu.org; Fri, 07 Jan 2022 03:41:39 -0500
Received: from eggs.gnu.org ([209.51.188.92]:38154)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wuxiaotian@loongson.cn>)
 id 1n5kOD-0006eR-EK
 for grub-devel@gnu.org; Fri, 07 Jan 2022 03:14:21 -0500
Received: from mail.loongson.cn ([114.242.206.163]:45792 helo=loongson.cn)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <wuxiaotian@loongson.cn>) id 1n5kOA-0006GA-GZ
 for grub-devel@gnu.org; Fri, 07 Jan 2022 03:14:21 -0500
Received: from localhost.localdomain (unknown [192.168.200.1])
 by mail.loongson.cn (Coremail) with SMTP id AQAAf9Cxq+hT9tdh9WgAAA--.1792S2;
 Fri, 07 Jan 2022 16:14:11 +0800 (CST)
From: Xiaotian Wu <wuxiaotian@loongson.cn>
To: grub-devel@gnu.org
Cc: git@xen0n.name
Subject: Add LoongArch support
Date: Fri,  7 Jan 2022 16:13:13 +0800
Message-Id: <20220107081320.55836-1-wuxiaotian@loongson.cn>
X-Mailer: git-send-email 2.32.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: AQAAf9Cxq+hT9tdh9WgAAA--.1792S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
 VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRUUUUUUUUU
 =
X-CM-SenderInfo: 5zx0xtprwlt0o6or00hjvr0hdfq/1tbiAQATCF3QvOoJfwAAs3
Received-SPF: pass client-ip=114.242.206.163;
 envelope-from=wuxiaotian@loongson.cn; helo=loongson.cn
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 07 Jan 2022 03:41:32 -0500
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
X-List-Received-Date: Fri, 07 Jan 2022 08:14:21 -0000

LoongArch is a new Loongson 3A5000 CPU instruction set, you can read documents[1] or visit the development community[2] to get more information.

[1]: https://loongson.github.io/LoongArch-Documentation/README-EN.html
[2]: https://github.com/loongson

This patch series will add the basic support for Loongarch architecture, it can compile on LoongArch and display the GRUB UI.

Please review the patches, thank you.




