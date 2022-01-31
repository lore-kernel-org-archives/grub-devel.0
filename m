Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nEUeo-0003vn-KL
	for mharc-grub-devel@gnu.org; Mon, 31 Jan 2022 06:15:38 -0500
Received: from eggs.gnu.org ([209.51.188.92]:35622)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gmazyland@gmail.com>)
 id 1nEUeX-0003ro-5Z
 for grub-devel@gnu.org; Mon, 31 Jan 2022 06:15:23 -0500
Received: from [2a00:1450:4864:20::635] (port=41638
 helo=mail-ej1-x635.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <gmazyland@gmail.com>)
 id 1nEUeV-0006Co-Ep
 for grub-devel@gnu.org; Mon, 31 Jan 2022 06:15:20 -0500
Received: by mail-ej1-x635.google.com with SMTP id a8so41824441ejc.8
 for <grub-devel@gnu.org>; Mon, 31 Jan 2022 03:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=message-id:date:mime-version:user-agent:subject:content-language:to
 :references:from:in-reply-to:content-transfer-encoding;
 bh=FZbvCcOcU8tqyDPDxgVehTEn+xt5cHHkUeOkXO/q8FE=;
 b=jfo81EHRl3rjlEyE1dIW7qAqD396yik5IZp5L+shkmECDTeYHH7SLAIsKqQSwUA+1I
 8vRnhZr6BkzK3PX5i/Ina6HGgN/oYp1/3KXtiq8VbYy4zjnHXRkst3Dg+4WdWYh4Gp7b
 4mPHMKnUY4df4PPZMY/e8w2Ec2kMCDynkFO7vf/l+zcWPJ2mRKD6KCOKjw5Ok1c/SiYF
 PZXNw5NKhY5YBBI/IUxv4bF36TQBzNgIr86u09iDb5o59ocyG/f27XhHxNbXaFaESYGT
 btthxIg7nEuKkwIouD7wv5orYFPYUyOeLP82jDZBaoPGvOE2TzKjCRgj9yzIGAsnEewT
 CrDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:message-id:date:mime-version:user-agent:subject
 :content-language:to:references:from:in-reply-to
 :content-transfer-encoding;
 bh=FZbvCcOcU8tqyDPDxgVehTEn+xt5cHHkUeOkXO/q8FE=;
 b=W+FrmIdepkS5fsFYIb9Ljua4TEWUKimiVAwm4VGELD2Yn3sO1NYOXMRRHJYvPoeYkU
 cMLBp7Z8a/zk55Sau7yjBjBN+sXyPw6Ku9uMshLTYOsRvdGUxHDtc484cD/lq/1TXHYQ
 rsP3+J56huozBNJ6oSLQcaSXnBQHmE235DzKgw0Zysz/+wQOMYHRM48UXMUDJZZvYAWj
 6bs9wQ1n2Y36r+5uWxjAXnEqpJLfzJ4cwRtrtG91cuoJCKBmmcbdL3XEPNWooNaCvsp1
 KC91wGd9YXK4np8Xr04a9G5dkwrewDiXDJUGNks5BiA6OBiPdePQ6djJ6shMiuWKx0Sj
 QC9g==
X-Gm-Message-State: AOAM533qVZdndUk+QXEcgvd4nqJuciUa2y71C1wmRsq+Fdei/uXXf+xu
 qddQlQ+txenSvG7Fy8RalmE2gAvwCr8=
X-Google-Smtp-Source: ABdhPJziVTHVC30T19AvDAS2u0+wZ7eHxkkplo6w+uuWy71ZBX0+6ZD5uGHZgl3ukXcNAVGM12uN0w==
X-Received: by 2002:a17:907:60cf:: with SMTP id
 hv15mr16369804ejc.702.1643627716385; 
 Mon, 31 Jan 2022 03:15:16 -0800 (PST)
Received: from [147.251.77.5] (dhcp-77-005.eduroam.muni.cz. [147.251.77.5])
 by smtp.gmail.com with ESMTPSA id gc12sm13564238ejb.23.2022.01.31.03.15.15
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 31 Jan 2022 03:15:15 -0800 (PST)
Message-ID: <73548fe6-5f26-3883-d069-33806b76bc0d@gmail.com>
Date: Mon, 31 Jan 2022 12:15:14 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.5.1
Subject: Re: [PATCH 1/2] plainmount: Support decryption of devices encrypted
 in plain mode.
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Maxim Fomin <maxim@fomin.one>
References: <HQqG3ipTdbAzwGhGMlJBPk8bhJy2CKxTi6MiFYM4-xS1hePHFTDvgLvXswSRjhLmabVAN5ckbC4QZr4u1WwxsvKFxHJNoj7AnphPNDTztBI=@fomin.one>
From: Milan Broz <gmazyland@gmail.com>
In-Reply-To: <HQqG3ipTdbAzwGhGMlJBPk8bhJy2CKxTi6MiFYM4-xS1hePHFTDvgLvXswSRjhLmabVAN5ckbC4QZr4u1WwxsvKFxHJNoj7AnphPNDTztBI=@fomin.one>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2a00:1450:4864:20::635
 (failed)
Received-SPF: pass client-ip=2a00:1450:4864:20::635;
 envelope-from=gmazyland@gmail.com; helo=mail-ej1-x635.google.com
X-Spam_score_int: -12
X-Spam_score: -1.3
X-Spam_bar: -
X-Spam_report: (-1.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 NICE_REPLY_A=-0.001, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Mon, 31 Jan 2022 11:15:24 -0000

On 30/01/2022 20:40, Maxim Fomin wrote:
> This patch introduces support for plain encryption mode (plain dm-crypt) via
> new module and command named 'plainmount'. The command allows to open devices
> encrypted in plain mode (without LUKS) with following syntax:
> +

...
> +#define GRUB_PLAINMOUNT_UUID        "00000000000000000000000000000000"
> +#define GRUB_PLAINMOUNT_CIPHER      "aes-cbc-essiv:sha256"
> +#define GRUB_PLAINMOUNT_DIGEST      "ripemd160"
> +#define GRUB_PLAINMOUNT_KEY_SIZE    256
> +#define GRUB_PLAINMOUNT_SECTOR_SIZE 512

Sooner or later we will have to change this default in cryptsetup
(as ripemd and CBC mode are no longer the best options) and you
you will create data corruption here (as there is no way in plain
mode to check that the mode is set correctly).

Not sure if it is possible, but in normal system it should be required
that these parameters are set in /etc/crypttab, grub should perhaps
require explicit setting them in config too?

Milan

