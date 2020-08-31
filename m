Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kCjyv-0000RQ-U1
	for mharc-grub-devel@gnu.org; Mon, 31 Aug 2020 09:36:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44698)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <florian.laroche@googlemail.com>)
 id 1kCfNg-0008JH-KK
 for grub-devel@gnu.org; Mon, 31 Aug 2020 04:41:36 -0400
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433]:33373)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <florian.laroche@googlemail.com>)
 id 1kCfNe-0007ml-OW
 for grub-devel@gnu.org; Mon, 31 Aug 2020 04:41:36 -0400
Received: by mail-pf1-x433.google.com with SMTP id u20so225246pfn.0
 for <grub-devel@gnu.org>; Mon, 31 Aug 2020 01:41:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=j2Rqj8SllvOS+nEKIDTtr+x4sJScYsFYLbYYMKvYb5w=;
 b=fVHZVky5VGH7eYjYk7brqZYC1XTRHRJi0bFusSm4NjhpJ3xkr+yu+7lBER1q8/oknQ
 4fxH+i95YxIP1vqb9idMLsHOP0RFLbv1Ku2DigTp1hy+//SFUoEzPxpbmRxAYydPHnDi
 nUMho2+icAWOdtnL9QFW8lF8e3tmVt6ur9dduH8XnmRsbmbjL67EPcmaLPbH3GV2WCxA
 pt6ddEROJSx9BToj5AEtvXb5c02mP2UCtNSkvIa6kNgflcSn2QnDvAx1eeBCAOMaECzk
 xY55GUpcLPsUhpJwUwEIkrcLhuBWb3clBH7Tp9BX+RxXiYVF+GrVyfvbDks5f+0BYUw1
 B6Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=j2Rqj8SllvOS+nEKIDTtr+x4sJScYsFYLbYYMKvYb5w=;
 b=MW8jVzPUECUUtsWWc7yw/ryeuffknj55HDx3BKLGOg3BIKt+kuHsT6Io1cuEt+7p+z
 smA5XeDKOvt92wT8XoazSPKG81aPtE5bdVXxVmXjaoE3EYzn+PJpOEcYYEGRdIrhbAfL
 pc7fZpM7A/L3WCv/4sPzRfoQLttfThhORX8pLPcInVUJIIdNHHF6DtcHRd/wNrSyXv/+
 VCF11tHtKOM3gO+ewQN+g83/tRZxJbKKcixsWKk3VBKWqgmBno94JOamZvjHfaawAe/z
 AtwY+qBGofUNLudDsflz/hKgzrl9SV/f5nFp0tPz1HrNZ5ZyBvDZmjY0NvpEzgHw4PGg
 rV/Q==
X-Gm-Message-State: AOAM532gCRf0WtjHZ7fIsreLBbuCyD2KuiToYPCE5ot5yDS4DdnVWzNB
 QmzeVGOAof98yOJBsPG9RRFs64R8byVoFh5Hc5JfPWys5f0=
X-Google-Smtp-Source: ABdhPJz+G1Fo0AlgIBqcp3lCvh4gMIsXZ3azl/EvWWYd18ETeYevy7OHBjWLfBAdbFq4yeGX5psL6GojJ61YbZmIDQ8=
X-Received: by 2002:a63:4a17:: with SMTP id x23mr462106pga.380.1598863293130; 
 Mon, 31 Aug 2020 01:41:33 -0700 (PDT)
MIME-Version: 1.0
From: Florian La Roche <florian.laroche@googlemail.com>
Date: Mon, 31 Aug 2020 10:40:57 +0200
Message-ID: <CANZrA2Y6JzO6zEakvk5qjv87W2iijKcX6TFPXD42snLCKp7aag@mail.gmail.com>
Subject: remove trailing semicolon mini-patch
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary="000000000000a1cd2705ae285e12"
Received-SPF: pass client-ip=2607:f8b0:4864:20::433;
 envelope-from=florian.laroche@googlemail.com; helo=mail-pf1-x433.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 31 Aug 2020 09:36:20 -0400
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
X-List-Received-Date: Mon, 31 Aug 2020 08:41:36 -0000

--000000000000a1cd2705ae285e12
Content-Type: text/plain; charset="UTF-8"

Hello grub-devel,

this change removes a trailing semicolon as it is not needed
and adjusts the code to look like the "source" line above.

best regards and thanks for grub,

Florian La Roche

--000000000000a1cd2705ae285e12
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0001-remove-unneccessary-trailing-semicolon.patch"
Content-Disposition: attachment; 
	filename="0001-remove-unneccessary-trailing-semicolon.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_kei9wam20>
X-Attachment-Id: f_kei9wam20

RnJvbSBlMTkyNTcxMzdmNzA1NDJkOThhZDVjOGEzMTVhMDE5Nzk4MzMxMzg4IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBGbG9yaWFuIExhIFJvY2hlIDxGbG9yaWFuLkxhUm9jaGVAZ21h
aWwuY29tPgpEYXRlOiBNb24sIDMxIEF1ZyAyMDIwIDEwOjM2OjUzICswMjAwClN1YmplY3Q6IFtQ
QVRDSF0gcmVtb3ZlIHVubmVjY2Vzc2FyeSB0cmFpbGluZyBzZW1pY29sb24KCi0tLQogdXRpbC9n
cnViLmQvNDFfY3VzdG9tLmluIHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCsp
LCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLmQvNDFfY3VzdG9tLmluIGIv
dXRpbC9ncnViLmQvNDFfY3VzdG9tLmluCmluZGV4IGZjYzIxYTk4Ny4uYTA4MzYzZGExIDEwMDY0
NAotLS0gYS91dGlsL2dydWIuZC80MV9jdXN0b20uaW4KKysrIGIvdXRpbC9ncnViLmQvNDFfY3Vz
dG9tLmluCkBAIC0zLDcgKzMsNyBAQCBjYXQgPDxFT0YKIGlmIFsgLWYgIFwke2NvbmZpZ19kaXJl
Y3Rvcnl9L2N1c3RvbS5jZmcgXTsgdGhlbgogICBzb3VyY2UgXCR7Y29uZmlnX2RpcmVjdG9yeX0v
Y3VzdG9tLmNmZwogZWxpZiBbIC16ICJcJHtjb25maWdfZGlyZWN0b3J5fSIgLWEgLWYgIFwkcHJl
Zml4L2N1c3RvbS5jZmcgXTsgdGhlbgotICBzb3VyY2UgXCRwcmVmaXgvY3VzdG9tLmNmZzsKKyAg
c291cmNlIFwkcHJlZml4L2N1c3RvbS5jZmcKIGZpCiBFT0YKIAotLSAKMi4yOC4wCgo=
--000000000000a1cd2705ae285e12--

