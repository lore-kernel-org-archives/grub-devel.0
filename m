Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ju2N6-0006Gl-E6
	for mharc-grub-devel@gnu.org; Thu, 08 May 2008 05:25:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ju2N4-0006GY-Ho
	for grub-devel@gnu.org; Thu, 08 May 2008 05:25:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ju2N2-0006GF-Qa
	for grub-devel@gnu.org; Thu, 08 May 2008 05:25:02 -0400
Received: from [199.232.76.173] (port=37828 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ju2N2-0006GB-Mz
	for grub-devel@gnu.org; Thu, 08 May 2008 05:25:00 -0400
Received: from py-out-1112.google.com ([64.233.166.177]:3591)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <isaacmarcos100010@gmail.com>) id 1Ju2N2-00039Z-Ei
	for grub-devel@gnu.org; Thu, 08 May 2008 05:25:00 -0400
Received: by py-out-1112.google.com with SMTP id u52so541134pyb.1
	for <grub-devel@gnu.org>; Thu, 08 May 2008 02:24:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:from:to:subject:date:user-agent:x-face:mime-version:content-type:content-transfer-encoding:content-disposition:message-id;
	bh=4bTkpNJTWvXtZdozj2xjWqBq95tp76v8WtMRxoBNfew=;
	b=k4kAveMHb2SU2T/vByCodfy4tDnQdWxEWN8rwAeMe6zuD4RSzknWretZRvXSiOU31AMw4mIHfu5fReX/bDULE00YUMXiezzdO6pdpux0VssqFFhxv9/7weQccGJqfDJT1PLT9yPLMAzqbV0UPT8AmPgwqgoLwoGBF+2OxvZ01gA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=from:to:subject:date:user-agent:x-face:mime-version:content-type:content-transfer-encoding:content-disposition:message-id;
	b=cMS1Pul3zDp5d661g67RBHzbC+QTQ2P4K79/sdHk3+EgDxgj76osAnEbxPqlPQ3vn80mZbixs6Khold2AJWYs0jvLzm9oJ6e5ysjB3YzD8zhwgQLN1BBV/ARxfofR5dGGDUPA8+dEkiz+tDV/N+Rr6L7Rjbo4MEd1aalpiK9ZWs=
Received: by 10.35.88.16 with SMTP id q16mr5928274pyl.66.1210238699029;
	Thu, 08 May 2008 02:24:59 -0700 (PDT)
Received: from dsktop01.iafcg.loc ( [190.75.165.30])
	by mx.google.com with ESMTPS id z38sm4486192pyg.25.2008.05.08.02.24.56
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 08 May 2008 02:24:58 -0700 (PDT)
From: "Isaac M. Marcos" <isaacmarcos100010@gmail.com>
To: grub-devel@gnu.org
Date: Thu, 8 May 2008 04:54:52 -0430
User-Agent: KMail/1.9.9
X-Face: x-y\t15800Zgk#"~:Drp1}fo=N%pB*F8(J'>p}vH!s^cOfk.OkJcPPD#tY{V}N3:"-2Y>=?utf-8?q?B=0A=09RudWYi=5BV?=(q[woD:$pX],WnaV2Pp"&mBYiTK3g}RJsiBF<mI:j:.411!]GX-#ZsM"(=?utf-8?q?n=5CdLM=0A=09=3FR=7CJ+A?="=+~22>y3IGy'H<B92"bv+8SdP(jBt!1'eS/(w9]R",U0SZL"N1jn\^}68bmX(=?utf-8?q?Fq=0A=09?="IrCdS*|mA1vM>+&N,g0%lZ5;
	$Ows7Zyv1D2r8s=]C=]6QHY=YyEr\;
	1=F4C76~*(=?utf-8?q?2l=7B9=23=0A=09Z=5Db1dNIHPtCCvypAZi-0=5D=25kTcGn=27x8A=5C=5F-/?=
	=?utf-8?q?7PW8=60?=<n`.yipecolK{0
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200805080454.54578.isaacmarcos100010@gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: grub-probe gets a segfault
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 08 May 2008 09:25:03 -0000

I have open a ticket in bugs.debian.org numbered 478401 referring to a 
segfault that grub-probe is getting.

Robert Millan suggested to bring this problem here.

What should i do?
Am i in the right place?

-- 
Isaac M. Marcos


