Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oXi0c-0003X9-Js
	for mharc-grub-devel@gnu.org; Mon, 12 Sep 2022 07:53:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37732)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jim945@mail.ru>) id 1oXi0W-0003Qy-Ae
 for grub-devel@gnu.org; Mon, 12 Sep 2022 07:53:45 -0400
Received: from smtp59.i.mail.ru ([217.69.128.39]:36646)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jim945@mail.ru>) id 1oXi0S-0005oO-He
 for grub-devel@gnu.org; Mon, 12 Sep 2022 07:53:43 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mail.ru;
 s=mail4; 
 h=In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Content-Type:From:Subject:Content-Type:Content-Transfer-Encoding:To:Cc;
 bh=N7zQfrlnZQ2VmLGVmRa/UM6cDyxi1ehnIwJYW6WGTyI=; 
 t=1662983620;x=1663073620; 
 b=TJf/HcnXEschbM8CbFQyhayEkdbWHgS+8ZIux5nyYuD9Ca+yvL/aUl582gxozE5Cj1Dbz7RzNBMPSFcsCDBKT8JCIG1pymPgwMOGCpx8dqmGRu1qZ8la/jMOwjZgTn8YFaUajXgJ6CV5xYawpoADjswp2N0WkAxmFs8XSax/K0rwx5IM0iNwLAWu4+hREE87iZRYKIEM74xml54qWl7GWgrj8KJgkVTQCoDH+mFcXYWT6+18Ee9ws2+zQz9HOZN6ez3KDkkXBPn6+lcPxnvTKcBnWLm/W+La06YTaZYWtQhasnYSX98lAH6G/tH8A36yu3Zam4SOO2/BUZbr85F3dw==;
Received: by smtp59.i.mail.ru with esmtpa (envelope-from <jim945@mail.ru>)
 id 1oXi0M-00067P-H0; Mon, 12 Sep 2022 14:53:35 +0300
Content-Type: multipart/alternative;
 boundary="------------jA4WcwCXlBzj345HdN55tzLl"
Message-ID: <a6a05b24-51f6-2424-7d36-f8db59a1af32@mail.ru>
Date: Mon, 12 Sep 2022 14:53:33 +0300
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.2.0
Subject: Re: Slow loading and GRUB work after commit 938c3760b
Content-Language: en-US
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org
References: <cc5b5650-a8ff-7702-2578-e3b606f88fb8@mail.ru>
 <20220912021557.cb5xo2mya33vamh2@GaryLaptop>
From: jim945 <jim945@mail.ru>
In-Reply-To: <20220912021557.cb5xo2mya33vamh2@GaryLaptop>
Authentication-Results: smtp59.i.mail.ru; auth=pass smtp.auth=jim945@mail.ru
 smtp.mailfrom=jim945@mail.ru
X-Mailru-Src: smtp
X-4EC0790: 10
X-7564579A: EEAE043A70213CC8
X-77F55803: 4F1203BC0FB41BD9BB8703851B44C881223256335AE64E1B7A1819065FCFBBDF1313CFAB8367EF908E2BE116634AD74D0F08437271BB554B9070C74E66A1BFE66B28702340A855E1F1CEB82050DA3836
X-7FA49CB5: FF5795518A3D127A4AD6D5ED66289B5278DA827A17800CE7DC6E0FF9A9D6BE87EA1F7E6F0F101C67BD4B6F7A4D31EC0BCC500DACC3FED6E28638F802B75D45FF8AA50765F7900637BFD6B3F1638522B88638F802B75D45FF36EB9D2243A4F8B5A6FCA7DBDB1FC311F39EFFDF887939037866D6147AF826D8D44B8C3DA3B0F268EF70F8F88A160F056F9789CCF6C18C3F8528715B7D10C86878DA827A17800CE70F3DDF2BBF19B93A9FA2833FD35BB23D9E625A9149C048EEB1593CA6EC85F86D2CC0D3CB04F14752D2E47CDBA5A96583BD4B6F7A4D31EC0BC014FD901B82EE079FA2833FD35BB23D27C277FBC8AE2E8B55D5BE2F85BDEC5FA471835C12D1D977C4224003CC836476EB9C4185024447017B076A6E789B0E975F5C1EE8F4F765FC52446826A0C3787E3AA81AA40904B5D9CF19DD082D7633A078D18283394535A93AA81AA40904B5D98AA50765F7900637C56DAFE6B7E4330CD81D268191BDAD3D698AB9A7B718F8C4D1B931868CE1C5781A620F70A64A45A98AA50765F79006372E808ACE2090B5E1725E5C173C3A84C3C5EA940A35A165FF2DBA43225CD8A89F89996616F10C96ACC6EABA9B74D0DA47B5C8C57E37DE458BEDA766A37F9254B7
X-C1DE0DAB: 9604B64F49C60606AD91A466A1DEF99B296C473AB1E142185AC9E3593CE4B31AB1881A6453793CE9274300E5CE05BD4401A9E91200F654B0F56C66D0505D983462A0B7FAC1A43EF03BF06C35815EA89A3DBC96050DF279479C2B6934AE262D3EE7EAB7254005DCED8DA55E71E02F9FC08E8E86DC7131B365E7726E8460B7C23C
X-C8649E89: 4E36BF7865823D7055A7F0CF078B5EC49A30900B95165D34F7CC4EA888783AE0A73E997DAA7ECCF2C7AE0B2A997C91E7C82EDE70E4F2BD3557D11805A3DF67AA1D7E09C32AA3244CD2A2A34B24B9DC5A17C77F587F45F8BDB038C9161EF167A1729B2BEF169E0186
X-D57D3AED: 3ZO7eAau8CL7WIMRKs4sN3D3tLDjz0dLbV79QFUyzQ2Ujvy7cMT6pYYqY16iZVKkSc3dCLJ7zSJH7+u4VD18S7Vl4ZUrpaVfd2+vE6kuoey4m4VkSEu530nj6fImhcD4MUrOEAnl0W826KZ9Q+tr5ycPtXkTV4k65bRjmOUUP8cvGozZ33TWg5HZplvhhXbhDGzqmQDTd6OAevLeAnq3Ra9uf7zvY2zzsIhlcp/Y7m53TZgf2aB4JOg4gkr2biojlrfVkOjGUc/KrR7MOmO8BQ==
X-Mailru-Sender: 00097D31F91C944BE40B9DFFF9A454DAEB111E01EEC39280C866071F8E694C58A67D15A7DB3994E9D4DCF7DF7BF12E811458020726E2BC9F511FF2930B279AAA84285AF20BA446005FEEDEB644C299C0ED14614B50AE0675
X-Mras: Ok
Received-SPF: pass client-ip=217.69.128.39; envelope-from=jim945@mail.ru;
 helo=smtp59.i.mail.ru
X-Spam_score_int: -39
X-Spam_score: -4.0
X-Spam_bar: ----
X-Spam_report: (-4.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 NICE_REPLY_A=-2.153, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001,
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
X-List-Received-Date: Mon, 12 Sep 2022 11:53:46 -0000

This is a multi-part message in MIME format.
--------------jA4WcwCXlBzj345HdN55tzLl
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


12.09.2022 05:15, Gary Lin пишет:
> On Sat, Sep 10, 2022 at 09:33:47AM +0300, jim945 via Grub-devel wrote:
>> Hi,
>>
>> I am compiling grubx64.efi with modulescpio exfat ext2 fat gzio iso9660
>> loopback lzopio newc normal ntfs part_gpt part_msdos probe read search tar
>> test configfile echo xzio squash4 sfs memdisk
>>
>> The prefix is stored in the sfs container.
>>
>> After applying patch 938c3760b, the boot time before the menu appears
>> reaches 15-20 minutes. The work is very slow.
>>
>> And in Qemu this problem does not appear.
> Sounds a similar problem discussed in another thread.
> https://lists.gnu.org/archive/html/grub-devel/2022-09/msg00005.html
>
> Maybe you could try to increase DEFAULT_HEAP_SIZE to 0x2000000 or some
> other larger value and see if the loadiing time is improved or not.
> https://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/kern/efi/mm.c#n42
>
> Gary Lin

This fix reduces the time before the menu appears to 8-10 minutes.

If important. The size grubx64.efi - 604K, prefix.sfs - 2M


--------------jA4WcwCXlBzj345HdN55tzLl
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
  </head>
  <body>
    <p><br>
    </p>
    <div class="moz-cite-prefix">12.09.2022 05:15, Gary Lin пишет:<br>
    </div>
    <blockquote type="cite"
      cite="mid:20220912021557.cb5xo2mya33vamh2@GaryLaptop">
      <pre class="moz-quote-pre" wrap="">On Sat, Sep 10, 2022 at 09:33:47AM +0300, jim945 via Grub-devel wrote:
</pre>
      <blockquote type="cite">
        <pre class="moz-quote-pre" wrap="">Hi,

I am compiling grubx64.efi with modulescpio exfat ext2 fat gzio iso9660
loopback lzopio newc normal ntfs part_gpt part_msdos probe read search tar
test configfile echo xzio squash4 sfs memdisk

The prefix is stored in the sfs container.

After applying patch 938c3760b, the boot time before the menu appears
reaches 15-20 minutes. The work is very slow.

And in Qemu this problem does not appear.
</pre>
      </blockquote>
      <pre class="moz-quote-pre" wrap="">
Sounds a similar problem discussed in another thread.
<a class="moz-txt-link-freetext" href="https://lists.gnu.org/archive/html/grub-devel/2022-09/msg00005.html">https://lists.gnu.org/archive/html/grub-devel/2022-09/msg00005.html</a>

Maybe you could try to increase DEFAULT_HEAP_SIZE to 0x2000000 or some
other larger value and see if the loadiing time is improved or not.
<a class="moz-txt-link-freetext" href="https://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/kern/efi/mm.c#n42">https://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/kern/efi/mm.c#n42</a>

Gary Lin
</pre>
    </blockquote>
    <p><span class="VIiyi" lang="en"><span class="JLqJ4b ChMk0b"
          data-language-for-alternatives="en"
          data-language-to-translate-into="ru" data-phrase-index="0"
          data-number-of-phrases="4"><span class="Q4iAWc">This fix
            reduces the time before the menu appears to 8-10 minutes.</span></span><span
          class="JLqJ4b" data-language-for-alternatives="en"
          data-language-to-translate-into="ru" data-phrase-index="1"
          data-number-of-phrases="4"><span class="Q4iAWc"> <br>
          </span></span></span></p>
    <p><span class="VIiyi" lang="en"><span class="JLqJ4b ChMk0b"
          data-language-for-alternatives="en"
          data-language-to-translate-into="ru" data-phrase-index="2"
          data-number-of-phrases="4"><span class="Q4iAWc">If important.</span></span>
        <span class="JLqJ4b ChMk0b" data-language-for-alternatives="en"
          data-language-to-translate-into="ru" data-phrase-index="3"
          data-number-of-phrases="4"><span class="Q4iAWc">The size
            grubx64.efi - 604K, prefix.sfs - 2M<br>
          </span></span></span></p>
    <p><br>
    </p>
  </body>
</html>

--------------jA4WcwCXlBzj345HdN55tzLl--

