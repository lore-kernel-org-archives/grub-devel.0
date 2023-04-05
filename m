Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pkBou-00023i-Tv
	for mharc-grub-devel@gnu.org; Wed, 05 Apr 2023 18:41:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stephane.coin@free.fr>)
 id 1pk9hY-0007ud-39
 for grub-devel@gnu.org; Wed, 05 Apr 2023 16:25:52 -0400
Received: from smtp4-g21.free.fr ([212.27.42.4])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stephane.coin@free.fr>)
 id 1pk9hW-0003ZN-42
 for grub-devel@gnu.org; Wed, 05 Apr 2023 16:25:51 -0400
Received: from [IPV6:2a01:cb04:460:9b00:356e:4402:8b38:c475] (unknown
 [IPv6:2a01:cb04:460:9b00:356e:4402:8b38:c475])
 (Authenticated sender: stephane.coin@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPSA id 7678F19F5B5
 for <grub-devel@gnu.org>; Wed,  5 Apr 2023 22:25:45 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
 s=smtp-20201208; t=1680726345;
 bh=eVtPjn3Cp0pBFulcMIBUW3rl8nDhwlpgaASRWuNkIR8=;
 h=Date:To:From:Subject:From;
 b=B8FUHeJ4TE7JUuIcNvfGiZwAGHk4TRTYJdSYD+m7vRE5SRnBMxZno0TMObo6ZzuuB
 g85vJ9YwIQMvnYiU3WEZRTKi+0HAhrPHkz6lT/zggBujjfPRmArkk7OdH70v61Y+/h
 0FzWFxQ9FiG/PKbu3DCTze4OoXUm7e0L0OaynLwk0rO4htUwrRt46pQ1hgcJULDqX4
 SQX3YVRYjDuUqsWe7RvA8xMzYf2ALFB8l0EB0ILbxGf0/N4hkEDk3r6l7P5QY00ikA
 zyDKl8kg/Wv+l6k6JeCR2+ik+sw19zU1Pint/UFZhbaFI1BcrV7B6bvFw+0HkUTBtk
 YaBwUr6g9aCXw==
Content-Type: multipart/alternative;
 boundary="------------npOlwiKV0CbE00SVwAqLKWFf"
Message-ID: <74ef7fe9-6f46-12e2-9199-4c5d01b2dc5e@free.fr>
Date: Wed, 5 Apr 2023 22:25:45 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.9.1
To: grub-devel@gnu.org
Content-Language: fr
From: Stephane Coin <stephane.coin@free.fr>
Subject: Grub r456 + cryptoluks
Received-SPF: pass client-ip=212.27.42.4; envelope-from=stephane.coin@free.fr;
 helo=smtp4-g21.free.fr
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 05 Apr 2023 18:41:35 -0400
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
X-List-Received-Date: Wed, 05 Apr 2023 20:25:52 -0000

This is a multi-part message in MIME format.
--------------npOlwiKV0CbE00SVwAqLKWFf
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

On Sat, Apr 01, 2023 at 12:09:17PM +0200, Stephane Coin wrote:

> Hello
>
> as we cant open a bug on git savannah , i send this by mail
>
> see result about cryptoluks and Grub version
>
> https://forum.manjaro.org/t/cant-boot-luks-encrypted-install-after-2023-03-31-stable-update/137411

Did you report this issue to the Manjaro GRUB maintainers? If not please
ask them for help first. If they are not able to help please ask them to
send the description of the problem to the grub-devel [1].

Daniel

[1]https://lists.gnu.org/mailman/listinfo/grub-devel

--------------npOlwiKV0CbE00SVwAqLKWFf
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit

<html>
  <head>

    <meta http-equiv="content-type" content="text/html; charset=UTF-8">
  </head>
  <body>
    <div class="moz-text-plain" wrap="true" style="font-family:
      -moz-fixed; font-size: 12px;" lang="x-western">
      <pre class="moz-quote-pre" wrap="">Hi,

On Sat, Apr 01, 2023 at 12:09:17PM +0200, Stephane Coin wrote:
</pre>
      <blockquote type="cite" style="color: #007cff;">
        <pre class="moz-quote-pre" wrap="">Hello

as we cant open a bug on git savannah , i send this by mail

see result about cryptoluks and Grub version

<a class="moz-txt-link-freetext" href="https://forum.manjaro.org/t/cant-boot-luks-encrypted-install-after-2023-03-31-stable-update/137411">https://forum.manjaro.org/t/cant-boot-luks-encrypted-install-after-2023-03-31-stable-update/137411</a>
</pre>
      </blockquote>
      <pre class="moz-quote-pre" wrap="">Did you report this issue to the Manjaro GRUB maintainers? If not please
ask them for help first. If they are not able to help please ask them to
send the description of the problem to the grub-devel [1].

Daniel

[1] <a class="moz-txt-link-freetext" href="https://lists.gnu.org/mailman/listinfo/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a>
</pre>
    </div>
    <p></p>
  </body>
</html>

--------------npOlwiKV0CbE00SVwAqLKWFf--

