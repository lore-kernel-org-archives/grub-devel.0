Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nVS4S-0006N9-68
	for mharc-grub-devel@gnu.org; Sat, 19 Mar 2022 01:56:12 -0400
Received: from eggs.gnu.org ([209.51.188.92]:35338)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <filippo.portera@unive.it>)
 id 1nVDnB-00010r-CO
 for grub-devel@gnu.org; Fri, 18 Mar 2022 10:41:26 -0400
Received: from [2a00:1450:4864:20::529] (port=33721
 helo=mail-ed1-x529.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <filippo.portera@unive.it>)
 id 1nVDn8-0007DK-JK
 for grub-devel@gnu.org; Fri, 18 Mar 2022 10:41:24 -0400
Received: by mail-ed1-x529.google.com with SMTP id r23so10592402edb.0
 for <grub-devel@gnu.org>; Fri, 18 Mar 2022 07:41:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=unive-it.20210112.gappssmtp.com; s=20210112;
 h=message-id:date:mime-version:user-agent:content-language:to:from
 :subject:content-transfer-encoding;
 bh=5JOqBGw7WCVYetVwFBA4thRLX2IhvEpVkkCjfZTWG+o=;
 b=KME0B2txbbg7b4huUmBJXa69nE+H69fINFYNWtQ0ke5ovZ7CNTbXpzuYcxH/JoHUsj
 D5ue92xHyazkSTFQmiLEZb5uAMC0m7jY0kSH/PwQyR15wey+mBu6sWYkI4xinksZRH5J
 zrQVqNWH4NzBubBexJfzdlMjacbwuyZKUmFIDJdkC1zl/ftg8BE2XtEwn3OmdoWOCVxg
 SqnHKHtMsb1S/pnBFho4Fly0XQ2R6WSuo4arYpqMEzN6jz2cu6EROvhMZb+dnT5ZBPge
 gRl1BfKrlMMNtl1IXgoXXRzdUyGovjIYOkJkSxEk3UA0B3tCNfhN5ZsxEE07NkqpT/9c
 3OFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:message-id:date:mime-version:user-agent
 :content-language:to:from:subject:content-transfer-encoding;
 bh=5JOqBGw7WCVYetVwFBA4thRLX2IhvEpVkkCjfZTWG+o=;
 b=wO4HekYQPMF7rUjE2n4nqIWgR9865B4TkPs9bfeYtWeTjWT3aLJulhMWcVSEUJb2KQ
 UHnwvu7nbAdL74KYL3JJB+U0Q0dBlDWrsfIIQEXWh12rdpF3G0xN88sT3mHcp3aj7A/V
 4veeFXlyrOk5emo9ohH9Np0GW4+pabwEEj2DVXhP0bqjBeM1Nn/VaXZDwSbxKEsNZ+ev
 k+Uqggg7Ms6fmZTz5f659UsjLhlBTgGBRgb6MSbe4VGKfWpTOHxyIo/sPCsKhn6XCFhM
 rkr1nz2/NAd0+9h96/uVJG8w2xStugk2gW9t1MNd8KjDTMpJGqDxHikD7K1zaEsVA2xZ
 8CEg==
X-Gm-Message-State: AOAM533oVPOGz+Yg9JVjy1CwaKbbjykAyavuq0N8OR0NSl/MQ8v9obdD
 Dj66/hdFdYxag9tqOxJH9b3mnJp5fTIECOtQhKJFyqpyXat1xDpoa9SXhE86RVtR1+Bli2bvzea
 8R5+omPWS9VzIbQG/HAlQqCt5Mg9ArM2hDokzvszLCqpxBSvZ9rYHBDsBkNzhTodFK2HBoA==
X-Google-Smtp-Source: ABdhPJwwNwrcsCFq9Ro3vInYRwWXhaXF6Ya7Ln5NEm18z4CZsjVb465QwLCr7vVnS/V0r3PY9F+HVA==
X-Received: by 2002:a05:6402:270b:b0:416:be51:1bd5 with SMTP id
 y11-20020a056402270b00b00416be511bd5mr9967147edd.99.1647614476822; 
 Fri, 18 Mar 2022 07:41:16 -0700 (PDT)
Received: from [157.138.20.65] (punto.dsi.unive.it. [157.138.20.65])
 by smtp.gmail.com with ESMTPSA id
 fx3-20020a170906b74300b006daecedee44sm3724203ejb.220.2022.03.18.07.41.15
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Mar 2022 07:41:16 -0700 (PDT)
Message-ID: <cb7ea388-f753-9c1d-ed1c-d89224e5f3e4@unive.it>
Date: Fri, 18 Mar 2022 15:41:15 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.5.0
Content-Language: en-US
To: grub-devel@gnu.org
From: "filippo.portera" <filippo.portera@unive.it>
Subject: Sorry to bother you
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2a00:1450:4864:20::529
 (failed)
Received-SPF: pass client-ip=2a00:1450:4864:20::529;
 envelope-from=filippo.portera@unive.it; helo=mail-ed1-x529.google.com
X-Spam_score_int: -4
X-Spam_score: -0.5
X-Spam_bar: /
X-Spam_report: (-0.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.659, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 19 Mar 2022 01:56:10 -0400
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
X-List-Received-Date: Fri, 18 Mar 2022 14:41:27 -0000

Hello,

I'm writing form the Università degli Studi "Ca' Foscari" di Venezia, 
Italy.

We have this issue:

74 PCs with dual boot (Windows 10, and Ubuntu 18.04 LTS), with Windows 
10 as the default boot option.

We would like to centralize the O.S. boot option selection process for 
the whole 74 PCs.

Do you think it would be possible to have the Grub2 software (that I 
think is installed near the MBR),

to query a TCP/IP socket in order to decide which operating system it 
chooses to boot?

Many thanks,

filippo portera


