Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nNb6n-0007Ie-Q6
	for mharc-grub-devel@gnu.org; Fri, 25 Feb 2022 08:58:10 -0500
Received: from eggs.gnu.org ([209.51.188.92]:44902)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1nNb68-0007Bs-IF
 for grub-devel@gnu.org; Fri, 25 Feb 2022 08:57:29 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124]:55835)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1nNb64-00059p-L8
 for grub-devel@gnu.org; Fri, 25 Feb 2022 08:57:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1645797443;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=QT7u9g6vr1WIyd9anAiIoC9Jr40L+6TwIL5WDG6PIGM=;
 b=DCDoq+BaoHniCv7c6b5x/RwchlDMpTGdAGcwxyamyEtDVm6ACv7y6Rp+BNuEzyH9SocPZ0
 50HR735tLPR6WkPmOBdKbNA6ctj7Upke/GP+7QOvClZJ5hPneai6vhqRMymU+0BYDAZdFa
 bG0UYlIRcgr2nQMfA48j34YAtr6aieQ=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-184-EpzoZyOdNCyBYkMeNZlXrg-1; Fri, 25 Feb 2022 08:57:22 -0500
X-MC-Unique: EpzoZyOdNCyBYkMeNZlXrg-1
Received: by mail-wm1-f69.google.com with SMTP id
 n31-20020a05600c3b9f00b003812242973aso1349885wms.4
 for <grub-devel@gnu.org>; Fri, 25 Feb 2022 05:57:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=QT7u9g6vr1WIyd9anAiIoC9Jr40L+6TwIL5WDG6PIGM=;
 b=TT/HorVnDRxk5AFfmvd86wjCl162yki6DXzUTt8qWzdcQTnGtiDak6QW2YmNslYXXo
 qZRS50DYLymvA2ixbEctsjxSPL6419mc08pZilarcuPxB1m1N/aUPqL14IV75NcDjcOZ
 gNR6guFTmK68Igg77JvtLbr9tOT1btopB5+maMIWKwZoe6f6W0SzIqr3cmrdOhdlLFKS
 QC30GcvDzbHlt5wijIV8dIKfh8Jv16hKrmsFR6e8A8sQFxEdCgtfEc3YkUDCLqPHUIV8
 7lZ2ObqktbhENEeoAdx1bOraGkEbyTFeoIIhj/hwPSYhRfmEAk6VxLL5njmebhpqoetD
 NUww==
X-Gm-Message-State: AOAM5317lPE21AhfPNlpTib/9xSsT2bOyvqYqJhD+vXNeNd86a6pMGna
 KrpuUE8Z8pPRR/MmFNdOhGdH3b6igG2R4NUdG+a07HusUH/JYD8YQAK4qde6SRRPhE/dCR6QsZn
 n9g5rDYPsYj67C6GUvu0YPYJDzqZ+hwGPiiB5a1T5xWh0ZUsYlDgC1j/LcjY/Iq8=
X-Received: by 2002:a1c:a483:0:b0:380:c27c:225b with SMTP id
 n125-20020a1ca483000000b00380c27c225bmr2790600wme.121.1645797440618; 
 Fri, 25 Feb 2022 05:57:20 -0800 (PST)
X-Google-Smtp-Source: ABdhPJzIO34JaQv0mpBMELDPkdtWS5aKnXZHbfLmaWiyQnW3kjl9jarOjQjtRqcHtaWwvhvsbrNmPQ==
X-Received: by 2002:a1c:a483:0:b0:380:c27c:225b with SMTP id
 n125-20020a1ca483000000b00380c27c225bmr2790581wme.121.1645797440286; 
 Fri, 25 Feb 2022 05:57:20 -0800 (PST)
Received: from t590.redhat.com (lfbn-gre-1-180-51.w90-112.abo.wanadoo.fr.
 [90.112.144.51]) by smtp.gmail.com with ESMTPSA id
 p30-20020a1c545e000000b003811f9102c0sm3911049wmi.32.2022.02.25.05.57.19
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Feb 2022 05:57:19 -0800 (PST)
From: =?UTF-8?q?Renaud=20M=C3=A9trich?= <rmetrich@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH v4 0/3] search: new --efidisk-only option on EFI systems
Date: Fri, 25 Feb 2022 14:57:14 +0100
Message-Id: <20220225135717.66410-1-rmetrich@redhat.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=rmetrich@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=rmetrich@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.082,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Fri, 25 Feb 2022 13:57:34 -0000

When using 'search' on EFI systems, we sometimes want to exclude devices
that are not EFI disks (e.g. md, lvm).
This is typically used when wanting to chainload when having a software
raid (md) for EFI partition:
with no option, 'search --file /EFI/redhat/shimx64.efi' sets root envvar
to 'md/boot_efi' which cannot be used for chainloading since there is no
effective EFI device behind.

This set of patches also refactor handling of --no-floppy option.

Changes in this version:

- split --no-floppy refactoring (patch 2/3)
- documented --efidisk-only option (patch 3/3)



