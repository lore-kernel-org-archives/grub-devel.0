Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nwJj7-0006SZ-U9
	for mharc-grub-devel@gnu.org; Wed, 01 Jun 2022 04:29:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50292)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1nwJj6-0006SR-NT
 for grub-devel@gnu.org; Wed, 01 Jun 2022 04:29:12 -0400
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529]:41584)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1nwJj5-0006JK-6N
 for grub-devel@gnu.org; Wed, 01 Jun 2022 04:29:12 -0400
Received: by mail-pg1-x529.google.com with SMTP id e66so1240513pgc.8
 for <grub-devel@gnu.org>; Wed, 01 Jun 2022 01:29:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=message-id:date:mime-version:user-agent:subject:content-language:to
 :references:from:in-reply-to:content-transfer-encoding;
 bh=3dLbrkLdEcknJu3gCFnczMTZa+BUqN+/YWFGOSQ+dTU=;
 b=obGWya47vFlljq+JXX9yDgaHlQJZC3C5+73UDXtVurtAkUyzoJvYyVJZl+K/QD5K6I
 UKXXyS/rKmD9+WN1jhl9u70GShEuqwR4cHz9VPrrO4M34APphzR+9FAcnLDdnNE/MAqB
 hYEP2MIqn3ODME+G02U9EmN+7KQ2DKgDpSJqvg7ww73i+1LxhdLoglt5h2zyBqhktLLr
 SZHgOeGtMzCfOQXT4u8q6q4NNfOQ//DGkHc8lGWnXAcD3NupTQTlW17ShEmuuIAObYRr
 lahbAko7+1ZezjochHCUJzDaSTh7yeUw3lyLE6qTYHOfc00SaZXFLjeCyHyY4Xn07Qke
 DWBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:message-id:date:mime-version:user-agent:subject
 :content-language:to:references:from:in-reply-to
 :content-transfer-encoding;
 bh=3dLbrkLdEcknJu3gCFnczMTZa+BUqN+/YWFGOSQ+dTU=;
 b=FclBOaMyY1hTFP8JxSwQuO+LORq6MxESvVSAavhmKph4kNc2AL88aFBKKeec06mKO+
 2hSuYDFeHeUAau1/wtK9i8QB1ZTHQGFKSRcwU9bJiaGyIxyiAVlhh/3jBC9/vpX7lv3D
 11qxW9PdwRCeliGnggs8mdVvaYmOrzM6/FNzt8y7nqesvgSSOmN4QaJjqZ0mV3vuMBrM
 Bw+zENJWobvh9kjkM6l2nOMKQmFqyfssg+JYqvpzme2xwsbkQoKHnyjRqMjZkAgPyr4+
 impYQK+LGvCPiSQgMV6mB7nUBlOG2P2x6kCh0QOZ5D92K9iLoIPKMl3qoxd09ob50KGv
 TA5A==
X-Gm-Message-State: AOAM530yKOmMyILFhZx1CoUM4R3hNRXrZe3d6m6i4gzHNAHWL24EugYG
 7g41qa6UvExxXx1KdkWnufkdB7ONhyQ=
X-Google-Smtp-Source: ABdhPJy/5sfjMBM0wTXHREKNtf0Xa/KnPLoIfoKH2p1kwfWaY54ozj0PmNx3rcjxcvqaTz33euckjw==
X-Received: by 2002:a63:6aca:0:b0:3ab:a56:126a with SMTP id
 f193-20020a636aca000000b003ab0a56126amr55709194pgc.576.1654072149674; 
 Wed, 01 Jun 2022 01:29:09 -0700 (PDT)
Received: from [0.0.0.0]
 (ec2-13-113-80-70.ap-northeast-1.compute.amazonaws.com. [13.113.80.70])
 by smtp.gmail.com with ESMTPSA id
 k6-20020a170902d58600b001615f64aaabsm863934plh.244.2022.06.01.01.29.08
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 01 Jun 2022 01:29:09 -0700 (PDT)
Message-ID: <635a44aa-4fad-721b-7cab-c8cacaed50d6@gmail.com>
Date: Wed, 1 Jun 2022 16:29:06 +0800
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.9.1
Subject: [PATCH v3] term/gfxterm: Preliminary HiDPI support
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20220601082309.116164-1-zhangboyang.id@gmail.com>
 <20220601082309.116164-2-zhangboyang.id@gmail.com>
From: Zhang Boyang <zhangboyang.id@gmail.com>
In-Reply-To: <20220601082309.116164-2-zhangboyang.id@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::529;
 envelope-from=zhangboyang.id@gmail.com; helo=mail-pg1-x529.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Wed, 01 Jun 2022 08:29:13 -0000

Hi,

Changes in [PATCH v3 1/2]:

To avoid interger overflow during scaling, this patch intruduces 
GRUB_FONT_MAX_DIMENSION and GRUB_FONT_MAX_SCALE. The font loader will 
now reject bad fonts and glyphs.


Changes in [PATCH v3 2/2]:

Make behavior configurable through a new environment variable 
'gfxterm_scale'.


Changes in [PATCH v2 1/2]:

It now caches scaled bitmaps in each corresponding glyph. So it can be 
reused if same glyph is used many times.


Best Regards,
Zhang Boyang

