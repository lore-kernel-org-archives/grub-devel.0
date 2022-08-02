Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oIjoz-0000nr-8z
	for mharc-grub-devel@gnu.org; Tue, 02 Aug 2022 00:47:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50798)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wuxiaotian@loongson.cn>)
 id 1oIjov-0000jP-6k
 for grub-devel@gnu.org; Tue, 02 Aug 2022 00:47:54 -0400
Received: from mail.loongson.cn ([114.242.206.163]:59516 helo=loongson.cn)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <wuxiaotian@loongson.cn>) id 1oIjoq-0004at-8V
 for grub-devel@gnu.org; Tue, 02 Aug 2022 00:47:52 -0400
Received: from [10.40.24.75] (unknown [192.168.200.1])
 by mail.loongson.cn (Coremail) with SMTP id AQAAf9DxAM9trOhiQhQBAA--.6085S3;
 Tue, 02 Aug 2022 12:47:42 +0800 (CST)
Subject: Re: [PATCH v5 0/9] Add support for LoongArch
To: development@efficientek.com
Cc: The development of GNU GRUB <grub-devel@gnu.org>, git@xen0n.name,
 daniel.kiper@oracle.com
References: <20220729071201.26223-1-wuxiaotian@loongson.cn>
 <20220730002121.332b7ff3@crass-HP-ZBook-15-G2>
 <1ebfcc31.b1f2.1824dd812d4.Coremail.wuxiaotian@loongson.cn>
 <20220801174421.12ff9315@crass-HP-ZBook-15-G2>
From: Xiaotian Wu <wuxiaotian@loongson.cn>
Message-ID: <8bed1722-af34-cc45-6ad4-9a7047f1cb2a@loongson.cn>
Date: Tue, 2 Aug 2022 12:47:41 +0800
User-Agent: Mozilla/5.0 (X11; Linux mips64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
MIME-Version: 1.0
In-Reply-To: <20220801174421.12ff9315@crass-HP-ZBook-15-G2>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 8bit
Content-Language: en-US
X-CM-TRANSID: AQAAf9DxAM9trOhiQhQBAA--.6085S3
X-Coremail-Antispam: 1UD129KBjvJXoWxWFyrJw48WF1fZw1fAw4UCFg_yoWrXryDpa
 9xK39Iqrs8tr10yr1xurW0qw4ayrnxCF17XaySyrWqkan8AryIyr13Ka1Yva9rZ3Z8Gw1Y
 qFn8Xry0vFyDC37anT9S1TB71UUUUUUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnUUvcSsGvfC2KfnxnUUI43ZEXa7xR_UUUUUUUUU==
X-CM-SenderInfo: 5zx0xtprwlt0o6or00hjvr0hdfq/1tbiAQAGCF3QvP9kqQABsN
Received-SPF: pass client-ip=114.242.206.163;
 envelope-from=wuxiaotian@loongson.cn; helo=loongson.cn
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Tue, 02 Aug 2022 04:47:54 -0000


在 2022/8/2 上午6:44, Glenn Washburn 写道:
> On Sat, 30 Jul 2022 14:43:02 +0800 (GMT+08:00)
> 武校田 <wuxiaotian@loongson.cn> wrote:
>
>> Thanks for your reply.
>>
>> &gt; Thanks for doing this testing. What are the values passed for the
>> &gt; configure options --build, --host, and --target?
>>
>> I compiled it on my local machine, using the Archlinux 2022.03 LoongArch
>> version, the iso and repository are here: https://mirrors.wsyu.edu.cn/loongarch/2022.03/
> Ok, so to be clear, build, host, and target are all loongarch
> arctitecture, correct?
Yes, build, host and target are all loongarch arctitecture.
>> &gt; Also, would you be able to run these tests again on a system with as
>> &gt; many of the make check test prerequisites installed? They are listed in
>> &gt; the INSTALL file in the repository root. This would allow the testing
>> &gt; of various GRUB filesystem code which is not happening now (the reason
>> &gt; many tests fail with ERROR).
>>
>> I will check the dependencies required by grub-fs-tester, thanks.
>>
>> &gt; There are two actual failure in the provided log. One is the functional
>> &gt; test, which are not expected to be working. The other is the partmap
>> &gt; test, which should be working. Its not clear exactly which sub-test of
>> &gt; the partmap test is failing (due to output not being very verbose). If
>> &gt; you add 'set -x' to the top of partmap_test and rerun the tests, I can
>> &gt; get a clearer picture of what's going on.
>> &gt;
>> &gt; Glenn
>> &gt;
>>
>> The details of this partmap_test are as follows:
>>
>> + echo 'Checking MSDOS partition types...'
>> Checking MSDOS partition types...
>> + create_disk_image /tmp/tmp.N6QvM6XPXY 64
>> + name=/tmp/tmp.N6QvM6XPXY
>> + size=64
>> + rm -f /tmp/tmp.N6QvM6XPXY
>> + dd if=/dev/zero of=/tmp/tmp.N6QvM6XPXY bs=512 count=1 seek=131071 status=noxfer
>> 记录了1+0 的读入
>> 记录了1+0 的写出
>> + parted -a none -s /tmp/tmp.N6QvM6XPXY mklabel msdos
>> + list_parts part_msdos /tmp/tmp.N6QvM6XPXY /tmp/tmp.dOULt2UJMN
>> + mod=part_msdos
>> + shift
>> + imgfile=/tmp/tmp.N6QvM6XPXY
>> + shift
>> + outfile=/tmp/tmp.dOULt2UJMN
>> + shift
>> + ./grub-shell --disk=/tmp/tmp.N6QvM6XPXY --modules=part_msdos
>> + echo ls
>> WARNING: Image format was not specified for '/tmp/tmp.N6QvM6XPXY' and probing guessed raw.
>>           Automatically detecting the format is dangerous for raw images, write operations on block 0 will be restricted.
>>           Specify the 'raw' format explicitly to remove the restrictions.
>> WARNING: Image format was not specified for '/tmp/tmp.mQzmZs2ROc' and probing guessed raw.
>>           Automatically detecting the format is dangerous for raw images, write operations on block 0 will be restricted.
>>           Specify the 'raw' format explicitly to remove the restrictions.
>> + cat /tmp/tmp.dOULt2UJMN
>> + tr -d '\n\r'
>> (hd0) (hd1) (hd1,gpt3) (hd1,gpt2,msdos1) (hd1,gpt2) (hd1,gpt1) + echo
>>
>> + check_output /tmp/tmp.dOULt2UJMN hd2
>> + outfile=/tmp/tmp.dOULt2UJMN
>> + shift
>> + for dsk in $@
>> + grep '(hd2)' /tmp/tmp.dOULt2UJMN
>> ++ cat /tmp/tmp.dOULt2UJMN
>> + echo '(hd2): disk/partiton not found in: (hd0) (hd1) (hd1,gpt3) (hd1,gpt2,msdos1) (hd1,gpt2) (hd1,gpt1) '
>> (hd2): disk/partiton not found in: (hd0) (hd1) (hd1,gpt3) (hd1,gpt2,msdos1) (hd1,gpt2) (hd1,gpt1)
>> + exit 1
>> FAIL partmap_test (exit status: 1)
>>
>> It looks like it can't find '(hd2)' in the output.
> Ok, I believe my comments on patch #9 will successfully address this.
>
> What is odd here is that the image file /tmp/tmp.N6QvM6XPXY appears to
> be reused from a prior test run because at this point is should not
> have gpt partitions, just an MSDOS header with no partitions. So
> something seems off here.

Ok, thank you for your comments in #9, I think I have fixed the issue, 
and partmap_test has passed.

-- 
Best Regards
Xiaotian Wu


