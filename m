Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mdcCh-0001L7-9l
	for mharc-grub-devel@gnu.org; Thu, 21 Oct 2021 13:50:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38470)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mdcCe-0001JO-FR
 for grub-devel@gnu.org; Thu, 21 Oct 2021 13:50:08 -0400
Received: from mail-qk1-x72d.google.com ([2607:f8b0:4864:20::72d]:42622)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mdcCS-0001TL-Aa
 for grub-devel@gnu.org; Thu, 21 Oct 2021 13:50:08 -0400
Received: by mail-qk1-x72d.google.com with SMTP id y10so2153727qkp.9
 for <grub-devel@gnu.org>; Thu, 21 Oct 2021 10:49:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=DLQNvXbg3jnXPr4q4LhMkEuMXwZq1+obRbLBNNFr93I=;
 b=L53spVUw7JenBiJbzDp8VNmQ6C4KUyJo+gQWpigFjeC0ufzHz8diUhfe4RzN8sW/q2
 zx0xEPvT6hHBmqvrr3OZM8LzHSc7hNYLYul0KzEN0lWUaabBrdaDl43/fpi4IXCTNP8g
 YGFM0Snsa0xMP8B9HoqEZO3L0C2OiU39d45Vy8GNByvaYW00JQMS4HurKEyZCSCSOjLi
 uY6LH+dnKvydUUvMX7oM1iRxbbvckUkQMP78xEpseCX2O3kimxpmdr/v5AcuEfjapdnh
 UNsL4Bbjijpng1KC5/N9CZT7CTHM64kPenhvbW85Ba01/9I142/+aG7XJ04mu+u5mxlD
 zSBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=DLQNvXbg3jnXPr4q4LhMkEuMXwZq1+obRbLBNNFr93I=;
 b=iFdauKq6DMFNu7Pwo1FA5MclpGrl0ziSCyMkLTMLyrsQdNn67n+LmS4Mljni1CeHSq
 XSJlNSJc1pU8GnjKDSiQfnpuF3smJLUUP1uAj52yPT1NbjqjhdpVlPAxAbaPJn89ZVgt
 akp3yXW2pLa7U3xK/wLrY8MH1aNCPCnl8I9yPrHNhaP+ecLg398BJYb7Jzlbd1/4nQmM
 3dVgeWtW1V4o2Pp5EQi7FgMHSb45qAyHj/GM4O4br3eJWzMIzxDQP6Dd1sPKXigNvog6
 Coh+M2hw75OgiKi2aamtdrRbf5MToFM23LJlUqEIRCGLvqKACu/+hIyaOt24PU/mzvil
 ugww==
X-Gm-Message-State: AOAM533LtmcTvfalYxgJ6RrFlftmMzBMmYlohB3aSy+MdUpbMUselBvP
 cMti5QUWdsU5Yr6IS1V9RRX51GTKEcJrAg==
X-Google-Smtp-Source: ABdhPJyhF02Ktm2hKztFuvMgttPCPbwt5yEq1U68P8s5PSbj0j7F/1dE3nYGhB52sl9+nTJRn7GZ1Q==
X-Received: by 2002:a37:6c45:: with SMTP id h66mr5687001qkc.468.1634838594326; 
 Thu, 21 Oct 2021 10:49:54 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id z14sm2780921qkb.91.2021.10.21.10.49.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 21 Oct 2021 10:49:53 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH] bootstrap: When a commit hash is specified,
 do a shallow fetch if possible
Date: Thu, 21 Oct 2021 12:49:19 -0500
Message-Id: <20211021174919.895813-1-development@efficientek.com>
X-Mailer: git-send-email 2.27.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::72d;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72d.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 21 Oct 2021 17:50:08 -0000

The gnulib sources are large but more importantly have lots of changes. So
initial checkout of the repository can take a long time when network or
cpu resources are limited. The later is especially acute in a non-KVM QEMU
virtual machine (which can take 40+ minutes compared to <30 seconds with
this change[1]). The problem is specific to how GRUB uses gnulib, which is
by pegging the desired checkout to a specific git revision. In this case,
git can not do a shallow clone by using the --depth option because git does
not know ahead of time how deep the revision is from the tip. So git must
clone the whole repository.

However, there is an alternate method that requires support from the git
server[2], namely by asking for a specific commit on fetch. Refactor to use
fetch and fallback to fetching the entire repository if fetching by commit
hash fails.

Currently the git server hosting the official gnulib git repository does not
support fetch by commit hash[3]. However, there are mirrors which do support
this[4], and can be specified by setting the $GNULIB_URL.

[1] https://savannah.nongnu.org/support/index.php?110553#comment1
[2] https://stackoverflow.com/a/3489576/2108011
[3] https://savannah.nongnu.org/support/index.php?110553
[4] https://github.com/coreutils/gnulib

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 bootstrap | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/bootstrap b/bootstrap
index 5b08e7e2d..914f911f8 100755
--- a/bootstrap
+++ b/bootstrap
@@ -665,9 +665,21 @@ if $use_gnulib; then
       shallow=
       if test -z "$GNULIB_REVISION"; then
         git clone -h 2>&1 | grep -- --depth > /dev/null && shallow='--depth 2'
+        git clone $shallow ${GNULIB_URL:-$default_gnulib_url} "$gnulib_path" \
+          || cleanup_gnulib
+      else
+        git fetch -h 2>&1 | grep -- --depth > /dev/null && shallow='--depth 2'
+        mkdir -p "$gnulib_path"
+        git -C "$gnulib_path" init
+        git -C "$gnulib_path" remote add origin ${GNULIB_URL:-$default_gnulib_url}
+        # Can not do a shallow fetch if fetch by commit hash fails because we
+        # do not know how the to go to get to $GNULIB_REVISION, so we must get
+        # all commits.
+        git -C "$gnulib_path" fetch $shallow origin "$GNULIB_REVISION" \
+          || git -C "$gnulib_path" fetch origin \
+          || cleanup_gnulib
+        git -C "$gnulib_path" reset --hard FETCH_HEAD
       fi
-      git clone $shallow ${GNULIB_URL:-$default_gnulib_url} "$gnulib_path" \
-        || cleanup_gnulib
 
       trap - 1 2 13 15
     fi
-- 
2.27.0


