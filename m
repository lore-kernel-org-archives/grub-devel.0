Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lAFZb-0002Fg-V3
	for mharc-grub-devel@gnu.org; Thu, 11 Feb 2021 12:16:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:53392)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1lAFZa-0002Dw-2C
 for grub-devel@gnu.org; Thu, 11 Feb 2021 12:16:10 -0500
Received: from mout.gmx.net ([212.227.17.20]:34625)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1lAFZX-0003Yz-Ee
 for grub-devel@gnu.org; Thu, 11 Feb 2021 12:16:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1613063765;
 bh=ae9/laUBZdtJvovrRveQAjBgld2Lq8sVk8xTa6ydTkE=;
 h=X-UI-Sender-Class:Subject:To:References:From:Date:In-Reply-To;
 b=MaIfhn6MJCzz3ipvxQ2HgHTmrsAmQz7giVwGBDe9NQzTz1G4hlR5puSGKXthTQmg4
 oKRvRagwFEP5/Q0xKg+nyDOjb+Z5FJVNPRzQC1Z5MwTye/2ROwR+eB+yQ1N8KG/9P4
 l7vZs9wanRZdJ7uhJuRrno5AjhRxqV02uiEt3fKc=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [192.168.123.70] ([62.143.246.89]) by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MvbBu-1m0Yk72JEc-00sdJB; Thu, 11
 Feb 2021 18:16:05 +0100
Subject: Re: [PATCH v2 1/2] efi: SPI NOR flash support
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <dbb0132e-54d1-f1ca-4d42-fbf81d8e9c86@gmx.de>
 <521ca300-6d1e-94ed-c87d-f4005a1f7870@gmx.de>
 <f121d27b-7ad0-bde2-11f8-25f7e2099dd5@gmx.de>
 <60272707-3e9c-2f7c-ceed-3ce1337f65b2@gmx.de>
 <ab9f7368-d882-1114-7bab-935a56dba529@gmx.de>
 <573c30ce-cc77-4188-d769-f7db636cfef6@gmx.de>
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
Message-ID: <e651d634-18e1-7586-797d-a1fde270f1d4@gmx.de>
Date: Thu, 11 Feb 2021 18:16:02 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.7.0
MIME-Version: 1.0
In-Reply-To: <573c30ce-cc77-4188-d769-f7db636cfef6@gmx.de>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:IH8roSZ3e0rjySXdoS8mhtoei1TfeSjRfBQ1zwc85y9aGToZYA4
 nvdGl2nrz1w/UBKadqkJ27VV8jcuea0ZqO921NfsDR4t8TPPKxGH75bG+P+upYgQ0cgdg6r
 6BTUophMXkcd4p9I/3Yr8qw60s7cWLj/G5naKawp57PqdFapZOJ93b67F5iEmBAj7tcQVjw
 QyPojqQdl0+AW4/IYpBPA==
X-UI-Out-Filterresults: notjunk:1;V03:K0:GzJ4lqXqFiE=:A5yBOUYa1MJlw4MT2235Y0
 B/j6kpnWLRVcLIQNSvMY7ZjqANp/J42HZPFxren+MqDAPuJcqTm984iplm8nOeHdlWp1prcMd
 zeMXi5gzMAp4byr2ZV4+nwaZxQvnr0d8hyvgYOoQZ55ioEFSVwWk6A//xjX+ttP51XOmWodfM
 sPhk88/5Gy2NIt2Doe0VzNPW3RCaoep3xs4VOdMHCBPspGGDM53ibqpWiD0lWRQ4Yg6AmrSAh
 R7NxMcAcav5wGrEymVqpUij27O9XF+T6ACILqtPiJHzMzbvL0ciaZ7cLu6mDrmX4sy6lnBOWP
 RZ/7UEsfDLk7MwuvQS3IM4Qk07uCZyABq7zJxXR50SaEGPG1aGe+Ju74hC/L0ylpJ8yf4XV2W
 2limokAjtoTIwyVsW0vrrpQneGSJzQDpmWxh4PrQAmE/qA8944m7zHQpfhSMyMvpcJI6CkxPg
 vRItW5gPB2l50CpHpjt+NfEuuKuHaCnv91h1e/fTZ7uSpQEVtB+nXH4Xnwq19Ap9teUTNfqC4
 LaYjrHZoJtrn1InXiG2Br1AXLgQ+tGudpVBVis9riqHIlCI0A/klRvIwBebuclOEnGxSQZuI6
 +HHs66F45+uzyZZRkEs6hZD5MiowfgYV8xRNDM84SOj7CRTmYaQOpcF/J33cV8f7GDtE7Ogb1
 Ab8n5Cftdv9m7FPJBRbl99w/Dy+emMIX/itldv1NjN2Wy1VNd9hvXk5jgUb/mxUUeYMwSaX4x
 /uBeHpfYwVay81Gn3/0CQOya7jlSNR8N6VscxeFnMG8UQgbu8JJ6erato+o8fkquWBtzZBvlD
 1uzLuVb0sev10KZ0EOD4lLflSpvAWNF64H9ocSTX4sL4FTwLhkqdwO6nNQq821iF90A6cloxg
 xq+kXQEJlEktbz3f5gbw==
Received-SPF: pass client-ip=212.227.17.20; envelope-from=xypron.glpk@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, FREEMAIL_FROM=0.001, NICE_REPLY_A=-0.119,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 11 Feb 2021 17:16:10 -0000

On 11.02.21 17:01, Michael Lawnick wrote:
> Am 11.02.2021 um 15:04 schrieb Heinrich Schuchardt:
>> On 11.02.21 13:50, Michael Lawnick wrote:
>>> Hi,
>>> Several boot parameters are stored in our SPI flash to configure the
>>> systems for different use cases.
>>
>> I still do not understand why you need access in GRUB. You can read and
>> write the SPI flash in U-Boot on your embedded system.
>
> In our latest system we get U-Boot from vendor. We try to change nothing
> in it. To execute our boot management we let start GRUB as an EFI app.
> The boot management needs configuration information which depends on
> customer deployment scenario saved in SPI flash. It is our boot
> management S/W which uses the EFI_SPI_NOR interface.

You should consider upstreaming your board to mainline U-Boot.

>
>> Maybe you could provide a short example script showing how the new
>> command would fit into the GRUB boot flow.
>
> The spi_nor command is more intended as an example application and for
> test, not intended for real use. I have no problem to deactivate it by
> default (put it to separate config module) or even completely remove it.
> My real point is the driver to abstract away the H/W and take EFI into
> use if available.

U-Boot does not provide the EFI_SPI_NOR_FLASH_PROTOCOL. How will you
ever use the spi_nor command?

How about creating a UEFI application that can run

* in the UEFI shell
* directly from the UEFI boot manager
* from GRUB EFI

and upstreaming that utility to Tianocore EDK II which already has the
protocol that you want to consume?

Best regards

Heinrich

