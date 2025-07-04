Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1FE2FC8303D
	for <grub-devel@archiver.kernel.org>; Fri,  4 Jul 2025 19:14:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uXlrL-0006Oj-95; Fri, 04 Jul 2025 15:14:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uXlrJ-0006OU-1D
 for grub-devel@gnu.org; Fri, 04 Jul 2025 15:14:05 -0400
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uXlrH-0007bj-Lb
 for grub-devel@gnu.org; Fri, 04 Jul 2025 15:14:04 -0400
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-453608ed113so13500825e9.0
 for <grub-devel@gnu.org>; Fri, 04 Jul 2025 12:14:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1751656440; x=1752261240; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=05MzqqD7DwVkotUAetR2FGmb9Kp9GqNKs+bnzJ255f8=;
 b=eGnf9m/W1LEhfKntRtDe7BCOOcdIQ7Hy99rc2towLVfcasp8QpHFZ3y16PFlm9J8BF
 dQczsHosl7RTcHBIQGCDNu/0ZfmG4lt0GtIsJPqIEV5Ogy4z+T53XyiLLEUzkCitE/vs
 v9z9Hwp76q9d9y3Q440KBPJsTJ/zEIKTXGHfg+F/evV/KYVYl+FPShtcK4jmdiMvOMje
 d+5vP8/jAlxroZVYBvsGO27xyw7gnO37p3iX3thNr09Yx3gLBJILCwE4PAQBuHfz3Vcs
 es2AMm2A7LlMEwk7+mGgKRUcBwPk6/45T7yNQP0PL7SZrOj0ydpKj02S5c/g/Ep7TBNv
 41ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1751656440; x=1752261240;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=05MzqqD7DwVkotUAetR2FGmb9Kp9GqNKs+bnzJ255f8=;
 b=kJWSQJg4XA0snJ4Axyc0lCTokkDGknkYdSuMHkzco4IQS19WH3aQb94LBLAs+I1pQY
 NEXluGx48N0czBpxZONeN2Y+wz6odtfexbzBMNvqqGtIle99RoVNLSrN1cbQflZ67PX5
 Ic2VcHveEryE6dqKIzEit/RTrMIRjiqMVzruzIAUtsB83JEKvf6kNcfOIGsVHg/q+Lin
 hrwAPC7UF2XOQRvkWu7L9n2UxyU2xkdOfkcWJFWnztbAQ09aK7czFvRh3+oGmdxsF3W4
 x4AGGB2j/nWqHtyHo4v1gFNDLsnf+V/JR1GYtu49WXUjVH540GVHFMus44cOohp2TvaI
 1Ndw==
X-Gm-Message-State: AOJu0Yx7056DyS2C4iNx9MfCE2C7ZhP3MUqNEI/qmMCOcp+EYcvvAKxu
 tq1pBNj0GMG5xl/aQeZNJwrkYgBs63YDbmAUFixx6mYhcHxaYDBCroCVGw4YfYC8
X-Gm-Gg: ASbGncvWUVwy9/ErQccfY+ZUTidRpZzb4FbvU7VW6sbXt+9ACLmNBC/ufnSKqnQD4Ib
 xKB7hDOFV3C0usezQCpNzpsiH0EiadmBJ63qUnLWDoRRJ8iGXz6OXG/aTsuLeOi6Lt+9z067G/b
 MkylpCicK1otaKCkCxk86ArrRtKiX2qh48Ga9dpdyDf/vGEN7U0TRBNJjbjaSWkpmiVfPOr5ErJ
 sYzkIbjC1LzKxvuTHKZWuX1lRJIr6lskV5Jhw9eyluDBQT/4ONIvm7xPj6BMqKu2J5bj8gDDOOo
 GRFFID7eV+PScVOxvbLgAT48XfhQdt5Qpvcaqzw0MAOmQDR/Pqst9DdN9ZKHneyXDibCTBL0Y41
 kQRlL5e6wwNZj6L5stzu0/uhibGt7
X-Google-Smtp-Source: AGHT+IFtzr+AAJFONhRLGbYlbfP7moSOKA9TMVAH0IhJP1kKgIVjm13Re1y2rnHDp80RX3GHURyDVQ==
X-Received: by 2002:a05:600c:5254:b0:454:ab1a:8c2a with SMTP id
 5b1f17b1804b1-454b30fff9emr35895165e9.24.1751656440258; 
 Fri, 04 Jul 2025 12:14:00 -0700 (PDT)
Received: from localhost (92-184-119-43.mobile.fr.orangecustomers.net.
 [92.184.119.43]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-454b1890626sm34852465e9.40.2025.07.04.12.13.58
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Jul 2025 12:13:59 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH v14 00/15] Import libgcrypt 1.11
Date: Fri,  4 Jul 2025 19:12:18 +0000
Message-ID: <20250704191334.128598-2-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x331.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SW1wb3J0IGxpYmdjcnlwdCAxLjExLiBDaGFuZ2VzOgoqIFdyb3RlIGEgZG9jIG9uIGhvdyB0byBp
bXBvcnQuCiogRml4ZWQgYSBtZW1vcnkgbGVhawoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
