Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gMxBM-0006wL-IT
	for mharc-grub-devel@gnu.org; Wed, 14 Nov 2018 10:34:20 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55320)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bmeng.cn@gmail.com>) id 1gMxBK-0006uY-95
	for grub-devel@gnu.org; Wed, 14 Nov 2018 10:34:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bmeng.cn@gmail.com>) id 1gMxBJ-0005gV-GM
	for grub-devel@gnu.org; Wed, 14 Nov 2018 10:34:18 -0500
Received: from mail-ed1-x542.google.com ([2a00:1450:4864:20::542]:38799)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <bmeng.cn@gmail.com>) id 1gMxBJ-0005ej-4K
	for grub-devel@gnu.org; Wed, 14 Nov 2018 10:34:17 -0500
Received: by mail-ed1-x542.google.com with SMTP id a2-v6so14031341edi.5
	for <grub-devel@gnu.org>; Wed, 14 Nov 2018 07:34:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=kF/3N8JJUSZYbBEmNhT1bbmIm8evJxAcB841zX/PUV8=;
	b=cOCPyWTX7OhMcx6fh0luHYX7PXiB4N4JzkpgDq/dpBgU6HcqCV8YXasHO1t2wLqVC/
	rcalp1m+BiWX4eCFbbweyKorj+SHXb2MGQ2uldF9H0u+TdNGud9UagO/+cWjd4mv091K
	9q0asuiKjHqgPKVdZpdO9llZMydI0mdTF72Uebsmf8BJVQUa0FoFS/w6+IawBNJ/aONo
	yJzOQ6XkvCoRHXNQWxQwcOUVvxveU1Zk200sOFq7dEX7GO75xG0pQY4iJnyuuh8t2MXJ
	NW0bVIsfSmhT8kIsdpEumh3cWcyE3p4FvL2nKwbfpUKnwAnaud/EuCgCLKSEAdDuFeVn
	ArjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=kF/3N8JJUSZYbBEmNhT1bbmIm8evJxAcB841zX/PUV8=;
	b=F8a3O/eMDNhjaaqZ3EwCMSRqXCXDzsy5XL0DsriC7EJJAetlneQ4hijhLP64tVcmqJ
	fJ11ybKa31JuoUxBoiwK+i4ozvJGZ5w/jSu45ieW+pKGA4c9pPkwhlhO9zvwZSrL8eAm
	luaaeYvQyuOyD1K+pH6+ourSEZFWl0t72sbOhumFZmRA5dqckiACmHvosd2CAIFWC7cl
	NU0idI3f3TukfLMrA9JQu/aAr+eQuD0+VMvzl5XoEUc04iOeFljfKq84a4ehTg2/dpo3
	yMHbyDJx8VF/aSMO640TSu95rFQxiJFjZlnh91KWzqYdwegzl7nbinwNSyJ+SZHfgLFf
	s6MA==
X-Gm-Message-State: AGRZ1gIKx1nZiMqW+sInW7f1Pg+m345KBl3zjG0BXShOgELHFZ2RLUp5
	QPvvSj9pkUIloeCnCyzDnoax7ek/OanRRU93MgM=
X-Google-Smtp-Source: AJdET5f7EpIHxoBzjb4ZqIU7mGy4K3wSeObp/8D69x5OinSmfpRTu/IkQ85EoF9SRWuW1dZhngHmo1NoHBGgiut6VUY=
X-Received: by 2002:a50:82c2:: with SMTP id
	60-v6mr2605818edg.281.1542209655961; 
	Wed, 14 Nov 2018 07:34:15 -0800 (PST)
MIME-Version: 1.0
References: <20181114131138.43713-1-agraf@suse.de>
	<20181114131138.43713-10-agraf@suse.de>
	<CAEUhbmV6GUGRWthdmC7Cv4V2F0Eo3eODejx82VuSOV0w-dhB6Q@mail.gmail.com>
	<mvm1s7nhe55.fsf@suse.de>
In-Reply-To: <mvm1s7nhe55.fsf@suse.de>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Wed, 14 Nov 2018 23:34:04 +0800
Message-ID: <CAEUhbmUs84uZDUnEp8yxg8JdX0Bo2Fz7rELSdkxq1CXMrcqCPA@mail.gmail.com>
Subject: Re: [PATCH v2 09/10] RISC-V: Add to build system
To: schwab@suse.de
Cc: Alexander Graf <agraf@suse.de>, grub-devel@gnu.org,
	leif.lindholm@linaro.org, pjones@redhat.com, paul.walmsley@sifive.com,
	david.abdurachmanov@gmail.com, 
	atish.patra@wdc.com, mchang@suse.com, Alistair.Francis@wdc.com, 
	Lukas Auer <lukas.auer@aisec.fraunhofer.de>, greentime@andestech.com, 
	rickchen36@gmail.com
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::542
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 14 Nov 2018 15:34:19 -0000

On Wed, Nov 14, 2018 at 11:28 PM Andreas Schwab <schwab@suse.de> wrote:
>
> On Nov 14 2018, Bin Meng <bmeng.cn@gmail.com> wrote:
>
> > - use riscv32-* toolchain to build riscv64 target (-m64 required)
> > - use riscv64-* toolchain to build riscv32 target (-m32 required)
>
> riscv does not use -m64/-m32.
>

Ah, yes! I was brain-dead. I actually wanted to say

- use riscv32-* toolchain to build riscv64 target (riscv32 cpu detected)
- use riscv64-* toolchain to build riscv32 target (riscv64 cpu detected)

and before I hit 'send', I changed it to -m32/-m64. Sorry for the wrong message.

Regards,
Bin

