Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oXj72-0000vD-Ll
	for mharc-grub-devel@gnu.org; Mon, 12 Sep 2022 09:04:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33388)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jim945@mail.ru>) id 1oXhdN-0007Di-Ch
 for grub-devel@gnu.org; Mon, 12 Sep 2022 07:29:50 -0400
Received: from smtp41.i.mail.ru ([94.100.177.101]:49146)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jim945@mail.ru>) id 1oXhdK-0001fj-J7
 for grub-devel@gnu.org; Mon, 12 Sep 2022 07:29:49 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mail.ru;
 s=mail4; 
 h=In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Content-Type:From:Subject:Content-Type:Content-Transfer-Encoding:To:Cc;
 bh=Wi/4imsQ0LOU10hCQoSOKwkHPQ45OYAbZ0VxVO1wt1g=; 
 t=1662982186;x=1663072186; 
 b=KNlxwk8rKxEVml/HzvUo0ydlRfI6fYHHfQb85xEdx00IMvTHr0wfDwkpxUQDHFx31oIf6Vp1xSLgNigauKqP+jUwSkeH4Pbr9bz7qXve2WlPnuJOuzTO46Lf+uxsm3m9/dfcIhcCOEg83GfULLvoAOER3IQURo2wS/MAIZkBEJ9LUNX7UqIyoYkbNSy6TpSXuFkw1Ga8EaZvfk7U7PfVDIBLaVbHSII48DCo1d9XEqLFHr6st4al2ez97ye79l1SLfbKZugtDr9nKaIUvo0VAZVwQTcMpW15VsM2xhVsaXM0yWBHg63UeeUI2W/acVTxT2I9hgp+9cEJSkmyUYN+7w==;
Received: by smtp41.i.mail.ru with esmtpa (envelope-from <jim945@mail.ru>)
 id 1oXhdD-0003di-N3; Mon, 12 Sep 2022 14:29:40 +0300
Content-Type: multipart/alternative;
 boundary="------------4WyLfUImcZpscUQDj5srr0wb"
Message-ID: <28f67c55-d011-3203-a03f-01827a860156@mail.ru>
Date: Mon, 12 Sep 2022 14:29:37 +0300
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.2.0
Subject: Re: Slow loading and GRUB work after commit 938c3760b
Content-Language: en-US
To: Zhang Boyang <zhangboyang.id@gmail.com>, grub-devel@gnu.org
Cc: glin@suse.com, dja@axtens.net, dkiper@net-space.pl,
 droidbittin@gmail.com, heinrich.schuchardt@canonical.com,
 langner.marcel@myiq.de, marcan@marcan.st, ps@pks.im
References: <cc5b5650-a8ff-7702-2578-e3b606f88fb8@mail.ru>
 <bce06a36-24eb-12aa-c967-8f3bf466f09a@gmail.com>
From: jim945 <jim945@mail.ru>
In-Reply-To: <bce06a36-24eb-12aa-c967-8f3bf466f09a@gmail.com>
Authentication-Results: smtp41.i.mail.ru; auth=pass smtp.auth=jim945@mail.ru
 smtp.mailfrom=jim945@mail.ru
X-Mailru-Src: smtp
X-7564579A: 646B95376F6C166E
X-77F55803: 4F1203BC0FB41BD98A32D11463CB84D8DBE198488F12EDB215767CC8983131FA182A05F538085040D53BDCF538E22072096367F161E350BA984AFB6CCF6170671A23EB18036EA69C
X-7FA49CB5: FF5795518A3D127A4AD6D5ED66289B5278DA827A17800CE74FF5DF51D335CFFFEA1F7E6F0F101C67BD4B6F7A4D31EC0BCC500DACC3FED6E28638F802B75D45FF8AA50765F7900637F28F4AF03526AA8F8638F802B75D45FF36EB9D2243A4F8B5A6FCA7DBDB1FC311F39EFFDF887939037866D6147AF826D820341BA6631889D707210F13A7D0C53F6F9789CCF6C18C3F8528715B7D10C86878DA827A17800CE73A9324DDA23307489FA2833FD35BB23D9E625A9149C048EE140C956E756FBB7ABDFBBEFFF4125B51D2E47CDBA5A96583BD4B6F7A4D31EC0BC014FD901B82EE079FA2833FD35BB23D27C277FBC8AE2E8B60CDF180582EB8FBA471835C12D1D977C4224003CC836476EB9C4185024447017B076A6E789B0E975F5C1EE8F4F765FC1CC939A714B191CC3AA81AA40904B5D9CF19DD082D7633A078D18283394535A93AA81AA40904B5D98AA50765F7900637A6BC3D7070A0091FD81D268191BDAD3D3666184CF4C3C14F3FC91FA280E0CE3D1A620F70A64A45A98AA50765F79006372E808ACE2090B5E1725E5C173C3A84C3C5EA940A35A165FF2DBA43225CD8A89FE3CA985283E39ABD262FEC7FBD7D1F5BB5C8C57E37DE458BEDA766A37F9254B7
X-C1DE0DAB: 9604B64F49C60606AD91A466A1DEF99B296C473AB1E142185AC9E3593CE4B31AB1881A6453793CE9274300E5CE05BD4401A9E91200F654B08B38D1BE91256DA762A0B7FAC1A43EF01006D00DEEE0CB5629CE3717670273509C2B6934AE262D3EE7EAB7254005DCED8DA55E71E02F9FC08E8E86DC7131B365E7726E8460B7C23C
X-C8649E89: 4E36BF7865823D7055A7F0CF078B5EC49A30900B95165D34806D3522FB05EB39A4F655CE5E15B81D2C0B919A12A64C187E7D6A25C98B3A097D4689602668FC3F1D7E09C32AA3244C00C3E82026EB6E234EFFEF41914F88766C24832127668422ED98077840A144B9
X-D57D3AED: 3ZO7eAau8CL7WIMRKs4sN3D3tLDjz0dLbV79QFUyzQ2Ujvy7cMT6pYYqY16iZVKkSc3dCLJ7zSJH7+u4VD18S7Vl4ZUrpaVfd2+vE6kuoey4m4VkSEu530nj6fImhcD4MUrOEAnl0W826KZ9Q+tr5ycPtXkTV4k65bRjmOUUP8cvGozZ33TWg5HZplvhhXbhDGzqmQDTd6OAevLeAnq3Ra9uf7zvY2zzsIhlcp/Y7m53TZgf2aB4JOg4gkr2biojlrfVkOjGUc9xmxzGfgG1oA==
X-Mailru-Sender: 00097D31F91C944BE40B9DFFF9A454DA9EDBB4FAFFD10A6ABF0021D31F9935EC32C27DD216757CADD4DCF7DF7BF12E811458020726E2BC9F511FF2930B279AAA84285AF20BA446005FEEDEB644C299C0ED14614B50AE0675
X-Mras: Ok
Received-SPF: pass client-ip=94.100.177.101; envelope-from=jim945@mail.ru;
 helo=smtp41.i.mail.ru
X-Spam_score_int: -46
X-Spam_score: -4.7
X-Spam_bar: ----
X-Spam_report: (-4.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 NICE_REPLY_A=-2.153, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 12 Sep 2022 09:04:28 -0400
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
X-List-Received-Date: Mon, 12 Sep 2022 11:29:51 -0000

This is a multi-part message in MIME format.
--------------4WyLfUImcZpscUQDj5srr0wb
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


10.09.2022 17:51, Zhang Boyang пишет:
> Hi
>
> On 2022/9/10 14:33, jim945 via Grub-devel wrote:
>> Hi,
>>
>> I am compiling grubx64.efi with modulescpio exfat ext2 fat gzio 
>> iso9660 loopback lzopio newc normal ntfs part_gpt part_msdos probe 
>> read search tar test configfile echo xzio squash4 sfs memdisk
>>
>> The prefix is stored in the sfs container.
>>
>> After applying patch 938c3760b, the boot time before the menu appears 
>> reaches 15-20 minutes. The work is very slow.
>>
>> And in Qemu this problem does not appear.
>>
>
> I'm not sure if this can help, could you please test if swapping "case 
> 0:" and "case 1:" at this position can reduce the problem? 
> "https://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/kern/mm.c?id=d9b4638c50b16d4722e66d334e2c1a674b4a45cc#n443"
>
> It seems GRUB is likely to try freeing disk cache first before 
> requesting new pages. Although I'm not sure, but I think swapping 
> "case 0:" and "case 1:" may fix this problem.
>
>
> Best Regards,
> Zhang Boyang


After swapping "case 0:" and "case 1:" works fine.

--------------4WyLfUImcZpscUQDj5srr0wb
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
  </head>
  <body>
    <p><br>
    </p>
    <div class="moz-cite-prefix">10.09.2022 17:51, Zhang Boyang пишет:<br>
    </div>
    <blockquote type="cite"
      cite="mid:bce06a36-24eb-12aa-c967-8f3bf466f09a@gmail.com">Hi
      <br>
      <br>
      On 2022/9/10 14:33, jim945 via Grub-devel wrote:
      <br>
      <blockquote type="cite">Hi,
        <br>
        <br>
        I am compiling grubx64.efi with modulescpio exfat ext2 fat gzio
        iso9660 loopback lzopio newc normal ntfs part_gpt part_msdos
        probe read search tar test configfile echo xzio squash4 sfs
        memdisk
        <br>
        <br>
        The prefix is stored in the sfs container.
        <br>
        <br>
        After applying patch 938c3760b, the boot time before the menu
        appears reaches 15-20 minutes. The work is very slow.
        <br>
        <br>
        And in Qemu this problem does not appear.
        <br>
        <br>
      </blockquote>
      <br>
      I'm not sure if this can help, could you please test if swapping
      "case 0:" and "case 1:" at this position can reduce the problem?
<a class="moz-txt-link-rfc2396E" href="https://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/kern/mm.c?id=d9b4638c50b16d4722e66d334e2c1a674b4a45cc#n443">"https://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/kern/mm.c?id=d9b4638c50b16d4722e66d334e2c1a674b4a45cc#n443"</a><br>
      <br>
      It seems GRUB is likely to try freeing disk cache first before
      requesting new pages. Although I'm not sure, but I think swapping
      "case 0:" and "case 1:" may fix this problem.
      <br>
      <br>
      <br>
      Best Regards,
      <br>
      Zhang Boyang
      <br>
    </blockquote>
    <p><br>
    </p>
    <p><span class="VIiyi" lang="en"><span class="JLqJ4b ChMk0b"
          data-language-for-alternatives="en"
          data-language-to-translate-into="ru" data-phrase-index="0"
          data-number-of-phrases="2"><span class="Q4iAWc">After swapping
            "case 0:" and "case 1:" works fine.</span></span> </span></p>
  </body>
</html>

--------------4WyLfUImcZpscUQDj5srr0wb--

