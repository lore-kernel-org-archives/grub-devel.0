Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nYimJ-0005XX-4O
	for mharc-grub-devel@gnu.org; Mon, 28 Mar 2022 02:22:59 -0400
Received: from eggs.gnu.org ([209.51.188.92]:50154)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1nYimF-0005Wu-Er
 for grub-devel@gnu.org; Mon, 28 Mar 2022 02:22:57 -0400
Received: from [2607:f8b0:4864:20::1036] (port=53042
 helo=mail-pj1-x1036.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1nYim9-0005Dt-8C
 for grub-devel@gnu.org; Mon, 28 Mar 2022 02:22:55 -0400
Received: by mail-pj1-x1036.google.com with SMTP id v4so13072886pjh.2
 for <grub-devel@gnu.org>; Sun, 27 Mar 2022 23:22:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=9vaFNqwKUd9X7gsUsEwfcjUSaY7ZnrgWvD0T18FXSKI=;
 b=WN3qKnnyGAOvfLwONlGC1ZGyZxOM1F8ZVhm3n8uxDRWkCXe4VoFUxJMsB8TB9+cQYK
 PuAvg2QlOr1Iikcx3RBR9tCSxClZSpxq8JogQay3km+nhdaXyPlkQYpX1uznheVvsHSa
 0tEqs7+lVwkZKFbHvHziFV4EjIZpY/VuaInf0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=9vaFNqwKUd9X7gsUsEwfcjUSaY7ZnrgWvD0T18FXSKI=;
 b=nxQ/XwQDOrUjSMpDqPEHL8rJ6jue1JxmhwxnUpYwRRlJpLOK3Hv1odn5LnOCROS9iB
 ztu7FU2vJfdS45sT9OK0vIaXsp+TCzWwUhCYUCZcy0lJTRBKDs3afb2W1Zga2F8ZiZ82
 TkC1Ud00Me9aS1KhPrmBWgdhRI1SR3HB4iaa6jxjHhzACvSlvCUYooiEO5Uu555OFaq8
 huAPzofJvaperDYMx7t6A3ScTLSGBWoEXQ4UUL74JD2KItQTs/lbe9sgaPSTB+L2eQeP
 mBz/QoxDbE2GQwVBBlfeiV06uafvNNvrhWTjpPn3tJWCeZaPfJNo2i+mSgKrcpOEs6Xx
 IRWA==
X-Gm-Message-State: AOAM530/sWPuW+3hovpnyVlyYBnOh8lOB4fjuUyy9lCvVJ1/8yq4W8j6
 VNhLAaxd/qZrples9hSIsWDjroB5T0WCBQ==
X-Google-Smtp-Source: ABdhPJz0dA54r5jVbj4QnV9WF+ScBLnosPBSp+f+GIvQFe3vywJBbl8nLbQWgyemQywQmbHM5E3orA==
X-Received: by 2002:a17:90a:8591:b0:1b9:da10:2127 with SMTP id
 m17-20020a17090a859100b001b9da102127mr39148565pjn.13.1648448567063; 
 Sun, 27 Mar 2022 23:22:47 -0700 (PDT)
Received: from localhost ([2001:4479:e000:e400:743e:bc3e:ec72:bf20])
 by smtp.gmail.com with ESMTPSA id
 w24-20020a639358000000b00385fcbf8e55sm12184160pgm.28.2022.03.27.23.22.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Mar 2022 23:22:46 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: grub-devel@gnu.org
Cc: leif@nuviainc.com, stefanb@linux.ibm.com, ps@pks.im, dkiper@net-space.pl,
 Daniel Axtens <dja@axtens.net>
Subject: [PATCH v2 00/15] Dynamic allocation of memory regions and IBM vTPM v2
Date: Mon, 28 Mar 2022 17:22:25 +1100
Message-Id: <20220328062240.878781-1-dja@axtens.net>
X-Mailer: git-send-email 2.32.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::1036
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::1036;
 envelope-from=dja@axtens.net; helo=mail-pj1-x1036.google.com
X-Spam_score_int: -6
X-Spam_score: -0.7
X-Spam_bar: /
X-Spam_report: (-0.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 PDS_HP_HELO_NORDNS=0.659, RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793,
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
X-List-Received-Date: Mon, 28 Mar 2022 06:22:57 -0000

Hi all,

This is, at long last, an updated version of my series extending Patrick's
dynamic memory regions to ieee1275.

Noteworthy changes:

 - reworked debug prints as grub_dprintfs. Folded the ieee1275 ones into the
   ieee1275 patches.

 - reworked the ieee1275 runtime memory claiming to be more resilient and better
   documented.

 - fixed comment style and hopefully addressed all other change requests.

 - grub will now try asking for contiguous memory and then, if that fails, for
   discontiguous memory - in case region merging with the discontiguous memory
   is sufficient to allow the eventual allocation to succeed.

 - The ieee1275 code agressively rounds up the size of the region for a dynamic
   allocation - it will now retry with a more precise size if the larger
   allocation fails.

The memtool module is included as an RFC only and will require more work, as
discussed in the patch.

I've also included Stefan's vTPM patch - Stefan kindly tested that his patch
worked with my memory rework series. I have added his tested-by to relevant
Power-specific patches only.

Kind regards,
Daniel

Daniel Axtens (8):
  grub-shell: pseries: don't pass fw_opt to qemu
  mm: assert that we preserve header vs region alignment
  mm: when adding a region, merge with region after as well as before
  mm: debug support for region operations
  ieee1275: request memory with ibm,client-architecture-support
  ieee1275: drop len -= 1 quirk in heap_init
  ieee1275: support runtime memory claiming
  [RFC] Add memtool module with memory allocation stress-test

Patrick Steinhardt (6):
  mm: Drop unused unloading of modules on OOM
  mm: Allow dynamically requesting additional memory regions
  efi: mm: Always request a fixed number of pages on init
  efi: mm: Extract function to add memory regions
  efi: mm: Pass up errors from `add_memory_regions ()`
  efi: mm: Implement runtime addition of pages

Stefan Berger (1):
  ibmvtpm: Add support for trusted boot using a vTPM 2.0

