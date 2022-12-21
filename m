Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p7wQz-0007m0-NN
	for mharc-grub-devel@gnu.org; Wed, 21 Dec 2022 05:34:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <didier@slint.fr>) id 1p7wQu-0007lj-4q
 for grub-devel@gnu.org; Wed, 21 Dec 2022 05:34:47 -0500
Received: from darkstar.slint.fr ([172.105.89.79])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <didier@slint.fr>) id 1p7wQr-0002om-GJ
 for grub-devel@gnu.org; Wed, 21 Dec 2022 05:34:43 -0500
Received: from [192.168.1.37] (men75-h08-176-172-247-100.dsl.sta.abo.bbox.fr
 [176.172.247.100])
 by darkstar.slint.fr (Postfix) with ESMTPSA id 62641E1E38
 for <grub-devel@gnu.org>; Wed, 21 Dec 2022 10:34:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=slint.fr; s=default;
 t=1671615247; bh=txxd2A0/ehY4kdWvpkY76hnpSdno8iy8X8jAyUcmftQ=;
 h=Date:Subject:To:References:From:In-Reply-To:From;
 b=vEqdVDNI6JoliNHNBCfeDGDVcdgHl7+bbM7WA7UFS1d5nQ37JCNWLiwdUbsFcZGcv
 ML+0DrCpGJaSQgCJX5GHG1CtkDx+lRTtZ7xf/ypYqZjWTUmO64w4BlmZW7JnJPLhue
 meyS1m2LBw8r8crr5FmLBIL7P1xfT0GeU1tOkWXGBytwzIjbXSPrlPBkkiB9Pf3I3B
 3HZYoqe2WgSPAFoJgSE4IM0jH/LqAhekZB5os/Il0W3kDVvShny3usU9qxbU9+Gk6h
 WMReP5F2sPZKQ+oJ858Q+HtTklpLebmTL3dPDsybqFJDtdyd9JbPYwcKpu8Z6g3lNp
 CWtQNKDclAuDA==
Message-ID: <b9ea0621-55da-721a-e71c-dab38acf5dc0@slint.fr>
Date: Wed, 21 Dec 2022 11:34:37 +0000
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.6.0
Subject: Re: [RFC PATCH] kern/dl: Add module version check
To: grub-devel@gnu.org
References: <8490b57e-87e6-58ce-4d7a-c99ebf899b84@gmail.com>
 <15103386399840557260@scdbackup.webframe.org>
Content-Language: en-US
From: Didier Spaier <didier@slint.fr>
In-Reply-To: <15103386399840557260@scdbackup.webframe.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.105.89.79; envelope-from=didier@slint.fr;
 helo=darkstar.slint.fr
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, NICE_REPLY_A=-1.161, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 21 Dec 2022 10:34:48 -0000

Le 21/12/2022 à 09:43, Thomas Schmitt a écrit :
> I think that in any case an ISO made by grub-mkrescue should be tested.
> Maybe a distro developer is here who uses it for making a full fledged
> installation ISO or a live ISO.

I do for making a full fledged installation ISO in this function, with the
options you suggested privately:

make_iso() {
export MKRESCUE_SED_PARTNO=2
export MKRESCUE_SED_MODE=mjg
grub-mkrescue --locales='' --themes='' --compress=xz -V "$ISOLABEL" \
-o $PATHTOISO -iso_mbr_part_type 0x83 -partition_offset 16 -J \
--xorriso=./grub/grub-mkrescue-sed.sh $ISODIR
}

I'd be glad to help tetsing, if given detailed instructions about what to test
and how, as I am not a developer. However I can't test in Secure Boot enabled
context.

Cheers,
Didier

