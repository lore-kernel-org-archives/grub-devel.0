Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q6ZLP-0004Zv-EB
	for mharc-grub-devel@gnu.org; Tue, 06 Jun 2023 12:15:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1q6ZLO-0004Xg-1h
 for grub-devel@gnu.org; Tue, 06 Jun 2023 12:15:38 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1q6ZLL-0008NH-Rj
 for grub-devel@gnu.org; Tue, 06 Jun 2023 12:15:37 -0400
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com
 [209.85.218.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 297893F0E8
 for <grub-devel@gnu.org>; Tue,  6 Jun 2023 16:15:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1686068132;
 bh=taMLZtWTibEEXApwUZgU7fTPg3joDYBqi7966MVaVxw=;
 h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
 Content-Type:In-Reply-To;
 b=RtwkoOxvjXOIGM4LtY9WPtKVB/V9q7DJUVogEkJZmNp8ahHLrZCgno4FXxFHUnJK0
 Q5e0xUR8SIsHykbGJ2V2kN5362Kp40waLUCAB7Flo0bzfH9cDvLb/Kq/QPyh1c6el9
 uoF9IduVUFv/aARmnkTmdzTbpDXDDVU/1os1AI2aSBxWFoal4Oh6TqzuAVkRmKHfOW
 6lJ/xFFLX5JsP3PKI0JQJYonYHN9ff40tVnAwiHE6aWSEhB/tSXtbG+U6cVe0R6mOU
 GmgM9PPiwWkiLJI2mJDCmdiaRzx0fP5HUXH1HI1YYdU1DCA3S3IRb9/yCKSDhoBGFm
 KX4qU6jMehmSg==
Received: by mail-ej1-f69.google.com with SMTP id
 a640c23a62f3a-94a355cf318so521734866b.2
 for <grub-devel@gnu.org>; Tue, 06 Jun 2023 09:15:32 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1686068130; x=1688660130;
 h=in-reply-to:content-disposition:mime-version:references
 :accept-language:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=taMLZtWTibEEXApwUZgU7fTPg3joDYBqi7966MVaVxw=;
 b=GB4+1rbBKpGkf4YE/ug2ouSTPbwFv0IpgZom88FojNjZuRHnFPi7coii/SUnGVxL9F
 LtDoAMNh4Q7Z7YUBelget/z1JAmqW7acKHMB8jVfOoMG5d85V/QUk1jUWwT0Pb5TQota
 5JgWk/vel/Us3GbOuuxMqPLkkQNUji/9g+JsKDMDsNg9go3h5/M+CKRiVyWLFIdNY6Z4
 qA/PXtcSiBkjfziXL4IbnfD2gJd3K/zPWj1je/8qsyu2hTgFQNDVMLVSFmsPDSB1dtBJ
 F9eAnPfmvEGNulTACUeC2C+2imgwd9VKZvE1lN0zzT2R49QcMLNpYr8YKOtq3ZR+v0HK
 g/6A==
X-Gm-Message-State: AC+VfDzX1DsszPN5iISd8nhkxsGb9UccxIqj4ljtpoy6hze4PAKrPJAV
 yDLz8toUVduni+W4CJIZytZ4wahr9Qy5s3QUcg6Q0faDqVY93OwBXFXce8xkSO6v2q/X/e2yEfZ
 RuTfJoji3290CjyjVhD3hjmwyEs/8oEg0a408
X-Received: by 2002:a17:907:ea5:b0:96f:d780:5734 with SMTP id
 ho37-20020a1709070ea500b0096fd7805734mr3324941ejc.65.1686068130823; 
 Tue, 06 Jun 2023 09:15:30 -0700 (PDT)
X-Google-Smtp-Source: ACHHUZ4xHsICNa8Bg04LFPN4w/sud7mXsCiLOUfm4eI9wlrM/1S9Bj8O5HZxGUOw+fMMGwgerlheIg==
X-Received: by 2002:a17:907:ea5:b0:96f:d780:5734 with SMTP id
 ho37-20020a1709070ea500b0096fd7805734mr3324914ejc.65.1686068130557; 
 Tue, 06 Jun 2023 09:15:30 -0700 (PDT)
Received: from jak-t14-g3 ([2a02:908:2812:7d20::e336])
 by smtp.gmail.com with ESMTPSA id
 y11-20020a170906070b00b00974c32c9a75sm5476469ejb.216.2023.06.06.09.15.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 06 Jun 2023 09:15:29 -0700 (PDT)
Date: Tue, 6 Jun 2023 18:15:27 +0200
From: Julian Andres Klode <julian.klode@canonical.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Kees Cook <keescook@google.com>, Kees Cook <kees@ubuntu.com>
Subject: Re: [PATCH] osdep/linux: Fix md array device enumeration
Message-ID: <20230606161527.wlq4bhz7kg3qabpy@jak-t14-g3>
Accept-Language: de-DE, de, en-GB, en-US, en
References: <20230606161020.2337550-1-julian.klode@canonical.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230606161020.2337550-1-julian.klode@canonical.com>
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=julian.klode@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Tue, 06 Jun 2023 16:15:38 -0000

On Tue, Jun 06, 2023 at 06:10:21PM +0200, Julian Andres Klode wrote:
> From: Kees Cook <keescook@google.com>
> 
> GET_ARRAY_INFO's info.nr_disks does not map to GET_DISK_INFO's
> disk.number, which is an internal kernel index. If an array has had drives
> added, removed, etc, there may be gaps in GET_DISK_INFO's results. But
> since the consumer of devicelist cannot tolerate gaps (it expects to walk
> a NULL-terminated list of device name strings), the devicelist index (j)
> must be tracked separately from the disk.number index (i). But grub
> wants to only examine active (i.e. present and non-failed) disks, so how
> many disks are left to be queried must be also separately tracked
> (remaining).
> 
> Fixes: 49de079bbe1c ("... (grub_util_raid_getmembers): Handle "removed" disks")
> Fixes: 2b00217369ac ("... Added support for RAID and LVM")
> Fixes: https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/1912043
> Fixes: https://savannah.gnu.org/bugs/index.php?59887
> Signed-off-by: Kees Cook <kees@ubuntu.com>

I did not add a cover letter, I just found this patch in a merge request
on Debian's GitLab, and it still applies, but I haven't tested it
further than Kees did, and don't know what the test case is quite
honestly.
-- 
debian developer - deb.li/jak | jak-linux.org - free software dev
ubuntu core developer                              i speak de, en

