Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oWvMW-0007U6-CW
	for mharc-grub-devel@gnu.org; Sat, 10 Sep 2022 03:57:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38986)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jim945@mail.ru>) id 1oWu3x-0005Cx-TD
 for grub-devel@gnu.org; Sat, 10 Sep 2022 02:33:57 -0400
Received: from smtp41.i.mail.ru ([94.100.177.101]:42118)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jim945@mail.ru>) id 1oWu3v-00060Z-AC
 for grub-devel@gnu.org; Sat, 10 Sep 2022 02:33:57 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mail.ru;
 s=mail4; 
 h=Subject:From:To:MIME-Version:Date:Message-ID:Content-Type:From:Subject:Content-Type:Content-Transfer-Encoding:To:Cc;
 bh=qUDzVg64WZsvLbrMfE9gdIxQODfz63A7siHyabNBBwM=; 
 t=1662791635;x=1662881635; 
 b=vyvcoA5qgAP8UD+WjNOIk4mF7sWcoH/EwJGrSQpF21qc1jzbsTsPI2wSxPlcW1Fmvdei2mh28WOfD9ausc1onKHH4mofD6B/D2rgq1o7SDL/nBikeFWbaiN54gV8t0Lm1JLRs2o9hQ1pI0Ba1HWJhb1v2dTReLeMzIzrPwIZfLa8ATSvxgasvpSwaHJcny1jG/pfkzywGSvuQJpM1Ni0J/BkGcvI7Ol+T9nAJC6ub5inY/6doosIPisvYyQeTAqLvaaa0uN86VYfsC0fDL3naGc9mqaQ+NC188k/Q6LVmS5dxtU/6yiZwBw4KsO8MvOlSq+JuRBlYRryq/BA+pymgw==;
Received: by smtp41.i.mail.ru with esmtpa (envelope-from <jim945@mail.ru>)
 id 1oWu3o-0001JC-EU
 for grub-devel@gnu.org; Sat, 10 Sep 2022 09:33:48 +0300
Content-Type: multipart/alternative;
 boundary="------------GyhNTH0rnF4S0C2SNpHQCWY0"
Message-ID: <cc5b5650-a8ff-7702-2578-e3b606f88fb8@mail.ru>
Date: Sat, 10 Sep 2022 09:33:47 +0300
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.2.0
Content-Language: en-US
To: grub-devel@gnu.org
From: jim945 <jim945@mail.ru>
Subject: Slow loading and GRUB work after commit 938c3760b
Authentication-Results: smtp41.i.mail.ru; auth=pass smtp.auth=jim945@mail.ru
 smtp.mailfrom=jim945@mail.ru
X-Mailru-Src: smtp
X-4EC0790: 1
X-7564579A: B8F34718100C35BD
X-77F55803: 4F1203BC0FB41BD98A32D11463CB84D8DBE198488F12EDB2A1593EC5AB99EBA4182A05F53808504013140A5778C31D05757C14BF0BBDEF143F16BD8E5DBDC097DC26C32D9501E92E
X-7FA49CB5: FF5795518A3D127A4AD6D5ED66289B5278DA827A17800CE73AE72CEE53A788F4EA1F7E6F0F101C67BD4B6F7A4D31EC0BCC500DACC3FED6E28638F802B75D45FF8AA50765F7900637DEEC83A7CF8598608638F802B75D45FF36EB9D2243A4F8B5A6FCA7DBDB1FC311F39EFFDF887939037866D6147AF826D813F333E7CDD943415E1FA4DBB4E5E0856F9789CCF6C18C3F8528715B7D10C86878DA827A17800CE71AE4D56B06699BBC9FA2833FD35BB23D9E625A9149C048EEFAD5A440E159F97DC26CFBAC0749D213D2E47CDBA5A96583BD4B6F7A4D31EC0BC014FD901B82EE079FA2833FD35BB23D27C277FBC8AE2E8BAA1C5B227563B4AFA471835C12D1D977C4224003CC836476EB9C4185024447017B076A6E789B0E975F5C1EE8F4F765FCA0B07299E8877A383AA81AA40904B5D9CF19DD082D7633A078D18283394535A93AA81AA40904B5D98AA50765F79006372090CEEB98B1C054EC76A7562686271EEC990983EF5C03292E808ACE2090B5E14AD6D5ED66289B5259CC434672EE63711DD303D21008E298D5E8D9A59859A8B6B372FE9A2E580EFC725E5C173C3A84C338EA81B4404A249235872C767BF85DA2F004C90652538430E4A6367B16DE6309
X-C1DE0DAB: C20DE7B7AB408E4181F030C43753B8186998911F362727C4F3D9923D2ACB1A8F9C2B6934AE262D3EE7EAB7254005DCEDEDC807467853AD610003EFFB447AF238D59269BC5F550898728CF7B057D10C707AE820D2C17D0E56C6CDE5D1141D2B1CE6936DDD3B6CA3B4D57A97108278F79FC06FBCF0215CC8E8AD91A466A1DEF99B296C473AB1E14218F44BBEEB855B618E3D58D961240FA4EF6DABF04D5057A81F1E618B5D5F965AFDB936CB490224F2464EEA7BD89490CAC0EDDA962BC3F61961
X-C8649E89: 4E36BF7865823D7055A7F0CF078B5EC49A30900B95165D34B9F55CA4D2956E30D731E7E8E60DCAF3294B90776B56F1338B03B7296DFB5E1A331B9861D49A803B1D7E09C32AA3244C82337B9639D2369E74E2562F9FA5F0F9408A6A02710B73043EB3F6AD6EA9203E
X-D57D3AED: 3ZO7eAau8CL7WIMRKs4sN3D3tLDjz0dLbV79QFUyzQ2Ujvy7cMT6pYYqY16iZVKkSc3dCLJ7zSJH7+u4VD18S7Vl4ZUrpaVfd2+vE6kuoey4m4VkSEu530nj6fImhcD4MUrOEAnl0W826KZ9Q+tr5ycPtXkTV4k65bRjmOUUP8cvGozZ33TWg5HZplvhhXbhDGzqmQDTd6OAevLeAnq3Ra9uf7zvY2zzsIhlcp/Y7m53TZgf2aB4JOg4gkr2biojbL9S8ysBdXjc11DdpbImvKO9FjVh7v3T
X-Mailru-Sender: 00097D31F91C944B641A4B01575787774FDB05222A8CCA62968E2DA202684B2CC5BEFBA342E0173D912717565B3AA3B0C77752E0C033A69E09AF7705E760104D6747952572DF9696B4A721A3011E896F
X-Mras: Ok
Received-SPF: pass client-ip=94.100.177.101; envelope-from=jim945@mail.ru;
 helo=smtp41.i.mail.ru
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 10 Sep 2022 03:57:10 -0400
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
X-List-Received-Date: Sat, 10 Sep 2022 06:33:58 -0000

This is a multi-part message in MIME format.
--------------GyhNTH0rnF4S0C2SNpHQCWY0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

I am compiling grubx64.efi with modulescpio exfat ext2 fat gzio iso9660 
loopback lzopio newc normal ntfs part_gpt part_msdos probe read search 
tar test configfile echo xzio squash4 sfs memdisk

The prefix is stored in the sfs container.

After applying patch 938c3760b, the boot time before the menu appears 
reaches 15-20 minutes. The work is very slow.

And in Qemu this problem does not appear.

--------------GyhNTH0rnF4S0C2SNpHQCWY0
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<html>
  <head>

    <meta http-equiv="content-type" content="text/html; charset=UTF-8">
  </head>
  <body>
    <p><span class="VIiyi" lang="en"><span class="JLqJ4b ChMk0b"
          data-language-for-alternatives="en"
          data-language-to-translate-into="ru" data-phrase-index="0"
          data-number-of-phrases="12"><span class="Q4iAWc">Hi,</span></span><span
          class="JLqJ4b ChMk0b" data-language-for-alternatives="en"
          data-language-to-translate-into="ru" data-phrase-index="2"
          data-number-of-phrases="12"><span class="Q4iAWc"> <br>
          </span></span></span></p>
    <p><span class="VIiyi" lang="en"><span class="JLqJ4b ChMk0b"
          data-language-for-alternatives="en"
          data-language-to-translate-into="ru" data-phrase-index="2"
          data-number-of-phrases="12"><span class="Q4iAWc">I am
            compiling grubx64.efi with modules</span></span><span
          class="JLqJ4b" data-language-for-alternatives="en"
          data-language-to-translate-into="ru" data-phrase-index="3"
          data-number-of-phrases="12"><span class="Q4iAWc">
          </span></span><span class="JLqJ4b ChMk0b"
          data-language-for-alternatives="en"
          data-language-to-translate-into="ru" data-phrase-index="4"
          data-number-of-phrases="12"><span class="Q4iAWc">cpio exfat
            ext2 fat gzio iso9660 loopback lzopio newc normal ntfs
            part_gpt part_msdos probe read search tar test configfile
            echo xzio squash4 sfs memdisk</span></span><span
          class="JLqJ4b" data-language-for-alternatives="en"
          data-language-to-translate-into="ru" data-phrase-index="5"
          data-number-of-phrases="12"><span class="Q4iAWc">
          </span></span><span class="JLqJ4b ChMk0b"
          data-language-for-alternatives="en"
          data-language-to-translate-into="ru" data-phrase-index="6"
          data-number-of-phrases="12"><span class="Q4iAWc"><br>
          </span></span></span></p>
    <p><span class="VIiyi" lang="en"><span class="JLqJ4b ChMk0b"
          data-language-for-alternatives="en"
          data-language-to-translate-into="ru" data-phrase-index="6"
          data-number-of-phrases="12"><span class="Q4iAWc">The prefix is
            stored in the sfs container.</span></span><span
          class="JLqJ4b" data-language-for-alternatives="en"
          data-language-to-translate-into="ru" data-phrase-index="7"
          data-number-of-phrases="12"><span class="Q4iAWc">
          </span></span><span class="JLqJ4b ChMk0b"
          data-language-for-alternatives="en"
          data-language-to-translate-into="ru" data-phrase-index="8"
          data-number-of-phrases="12"><span class="Q4iAWc"><br>
          </span></span></span></p>
    <p><span class="VIiyi" lang="en"><span class="JLqJ4b ChMk0b"
          data-language-for-alternatives="en"
          data-language-to-translate-into="ru" data-phrase-index="8"
          data-number-of-phrases="12"><span class="Q4iAWc">After
            applying patch 938c3760b, the boot time before the menu
            appears reaches 15-20 minutes.</span></span> <span
          class="JLqJ4b ChMk0b" data-language-for-alternatives="en"
          data-language-to-translate-into="ru" data-phrase-index="9"
          data-number-of-phrases="12"><span class="Q4iAWc">The work is
            very slow.</span></span><span class="JLqJ4b"
          data-language-for-alternatives="en"
          data-language-to-translate-into="ru" data-phrase-index="10"
          data-number-of-phrases="12"><span class="Q4iAWc"> <br>
          </span></span></span></p>
    <p><span class="VIiyi" lang="en"><span class="JLqJ4b"
          data-language-for-alternatives="en"
          data-language-to-translate-into="ru" data-phrase-index="10"
          data-number-of-phrases="12"><span class="Q4iAWc"> </span></span><span
          class="JLqJ4b ChMk0b" data-language-for-alternatives="en"
          data-language-to-translate-into="ru" data-phrase-index="11"
          data-number-of-phrases="12"><span class="Q4iAWc">And in Qemu
            this problem does not appear.</span></span></span></p>
  </body>
</html>

--------------GyhNTH0rnF4S0C2SNpHQCWY0--

