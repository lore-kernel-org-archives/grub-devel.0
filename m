Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nDXcS-0001fy-Aq
	for mharc-grub-devel@gnu.org; Fri, 28 Jan 2022 15:13:16 -0500
Received: from eggs.gnu.org ([209.51.188.92]:37706)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chris@colorremedies.com>)
 id 1nDXcI-0001d6-4M
 for grub-devel@gnu.org; Fri, 28 Jan 2022 15:13:06 -0500
Received: from [2607:f8b0:4864:20::b30] (port=35765
 helo=mail-yb1-xb30.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <chris@colorremedies.com>)
 id 1nDXcG-0007Aw-09
 for grub-devel@gnu.org; Fri, 28 Jan 2022 15:13:05 -0500
Received: by mail-yb1-xb30.google.com with SMTP id c10so21886087ybb.2
 for <grub-devel@gnu.org>; Fri, 28 Jan 2022 12:12:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=colorremedies-com.20210112.gappssmtp.com; s=20210112;
 h=mime-version:from:date:message-id:subject:to;
 bh=ip4KEjVLLKRVcZUW4AQBk0o8qmfw5kao7ssl/5wEla8=;
 b=resq9hemHotsy/TYV0t50a3aQ0av2OPXcYTmQvW+WZT/AA4Wzy9Gq5VAcitynAm1uu
 bcAxiVb69L7WG+t2NTUAGDqiC0/ybipw83Lwe4jiyEzd3P6oCooNh71nXCImA91oHJAV
 RdPBcEnuVONHKgMCBlfEX2P1UdJL/1FjhqMv+dQboNhYu6jWqL4X7yqL00EO4PexRIsK
 1x55C1utQvOd4C9Qv0Zvs8BrSSBZ9oIK4Ob9Dg6GkAihI2WMgJt+StFNdE9F36NVxPx1
 tNSyFD+KaOcle5oMd6piMzvlDOtIk+NgUby0mZXJGd4us1wvh85/JSpjrucFEqgNld+w
 6RcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=ip4KEjVLLKRVcZUW4AQBk0o8qmfw5kao7ssl/5wEla8=;
 b=BESpWXC3uMy+dwhKzxOpsR9aw39DxcZaxnKoT7VUPcqeT63RdGIeznJRVoUxoMeE2k
 un7VLFLdpdR7pOZYZcbvWM5EVi26VbaEbLf87SojtCOPEPIOhz7MNTH3cWpMjF90Libo
 DoyOM3fZ+v0cvDwTH1qFlHbk0UpjbvUZBtZBmcRioF2atV514viNmNIrLxCkxWXhODVl
 QlVfV2tKu9KaW1qWBLyeyvhv4WdgTynWx7IaDxVGQ94fZkRxSiJ5KQ9Y0OSV0X2FitZy
 koLswJFocSQkDD1wRGHg5MW4F5ur1aAyPVY5MxeWL8Wmy5nN8QBumPUHujUr+iicyoWF
 MRqw==
X-Gm-Message-State: AOAM533ZctoMg9ZFUUznhZt/izRcoVe+vt9dOAcehi9HjVL/zI/s9ob1
 DIKwfhmkzqLMOloojzUa2IL7oVqwQtMHPOc428zmxpfq+heVFfub
X-Google-Smtp-Source: ABdhPJxwQrkWJmGgV0kSiCWLkwo4bstHqq0Mb3pM/5N/Bge3JMUCGXi3O5MWlruRxNxo/B3VlVOVbddCXtjDGuZB94g=
X-Received: by 2002:a25:8e0a:: with SMTP id p10mr13546802ybl.239.1643400777321; 
 Fri, 28 Jan 2022 12:12:57 -0800 (PST)
MIME-Version: 1.0
From: Chris Murphy <lists@colorremedies.com>
Date: Fri, 28 Jan 2022 13:12:41 -0700
Message-ID: <CAJCQCtR+4STKn8kBJF5ur7KJ-xZch2vtggPNsLw0wXz10MKbJQ@mail.gmail.com>
Subject: search by partition type guid supported?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::b30
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::b30;
 envelope-from=chris@colorremedies.com; helo=mail-yb1-xb30.google.com
X-Spam_score_int: 8
X-Spam_score: 0.8
X-Spam_bar: /
X-Spam_report: (0.8 / 5.0 requ) DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Fri, 28 Jan 2022 20:13:07 -0000

Hi,

I'm wondering if GRUB already has support for, or would consider
supporting, searching for GRUB root by partition type GUID rather than
by filesystem GUID.

e.g. instead of
search --no-floppy --fs-uuid --set=dev 20681947-2a83-451e-82dd-28e6beee18bb

do

search --no-floppy --type-uuid --set=dev bc13c2ff-59e6-4262-a352-b275fd6f7172

Where bc13c2ff... is the partition type code for XBOOTLDR as defined
in both the Discoverable Partitions and Boot Loader specifications.

https://systemd.io/BOOT_LOADER_SPECIFICATION/
https://systemd.io/DISCOVERABLE_PARTITIONS/

The goal is to make grub.cfg much more generic and portable, searching
by partition types rather than by specific and unique file system or
partition UUIDs.

Thanks,

-- 
Chris Murphy

