Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SZz7C-0008Oh-Fp
	for mharc-grub-devel@gnu.org; Thu, 31 May 2012 02:44:10 -0400
Received: from eggs.gnu.org ([208.118.235.92]:38831)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <parul.aggarwal@sibridgetech.com>) id 1SZz79-0008NV-Jd
	for grub-devel@gnu.org; Thu, 31 May 2012 02:44:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <parul.aggarwal@sibridgetech.com>) id 1SZz77-000183-Rm
	for grub-devel@gnu.org; Thu, 31 May 2012 02:44:07 -0400
Received: from mail-pb0-f41.google.com ([209.85.160.41]:56353)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <parul.aggarwal@sibridgetech.com>) id 1SZz77-00017Y-LL
	for grub-devel@gnu.org; Thu, 31 May 2012 02:44:05 -0400
Received: by pbbrp2 with SMTP id rp2so1068796pbb.0
	for <grub-devel@gnu.org>; Wed, 30 May 2012 23:44:03 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=google.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type
	:x-gm-message-state;
	bh=Iyb+FSWPcG8D9o+QZ2vZggXRdS30ZmbHrfc7MZP/NUs=;
	b=agCo/qt/xrWSIMPDWD5kaYXfBLHwdW3TUUfMKeIHMRpoIVXhR3VRWN73kEhc1SgLaY
	158setUqUJ0gC6oD6U+2Q40m0RV76KP4Fjk1sz9XxgWEk4GthtpX5kAuHMg3XzVxG5e2
	SZhLfs0C1Ky1eZBJKgv4EkvKD/XbhBwUoXEyeMoUU5fhxfoAc47hj7IrIR1vCPhg8r/B
	oDh5Ab1xsy1v3q+CBUWISbmNdTeMUhjyzzRP0FXdaRzXYjm9i1vmJnnsAYk6cywovKhH
	2yfkVc9nyleOhkecG56pDbg9qippCCRC8SeGT+ttWoQ18SATK/rKea/hY76/xZ3WnnrD
	NlHg==
MIME-Version: 1.0
Received: by 10.68.221.72 with SMTP id qc8mr3753493pbc.63.1338446642864; Wed,
	30 May 2012 23:44:02 -0700 (PDT)
Received: by 10.68.16.36 with HTTP; Wed, 30 May 2012 23:44:02 -0700 (PDT)
Date: Thu, 31 May 2012 12:14:02 +0530
Message-ID: <CAEcpi1KmRTmu22Uhyn2ASLFU=v7wgDri6fYEV5uJke+aZQaqew@mail.gmail.com>
Subject: Standalone Application in GRUB
From: Parul Aggarwal <parul.aggarwal@sibridgetech.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=e89a8ff2567cb2e2e704c14f6416
X-Gm-Message-State: ALoCoQlzig1Hu0ze8S1MCJsAW7DOCSfjErt5wdEu1LHBqLLIJO5VVdsr5Hm5HJpJWAiwFrK3Cr2V
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.160.41
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 31 May 2012 06:44:08 -0000

--e89a8ff2567cb2e2e704c14f6416
Content-Type: text/plain; charset=ISO-8859-1

Hello,

I have a standalone application which I want to run in GRUB environment
i.e. for e.g at GRUB prompt. So the flow would be I enter grub prompt and
from there run my standalone application binary. By adding multiboot header
to the binary I am able to do that.

Now in my application I want to access GRUB functions for e.g.
grub_printf(), so when I add this to my application and run the application
hangs. Can anyone suggest how to access GRUB functions from my application?
Is it possible?

What is the method defined in GRUB to run a custom application which uses
grub functions? Is grub modules the way or we can go with standalone binary?

Please suggest.

Thanks,

--e89a8ff2567cb2e2e704c14f6416
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hello,<br><br>I have a standalone application which I want to run in GRUB e=
nvironment i.e. for e.g at GRUB prompt. So the flow would be I enter grub p=
rompt and from there run my standalone application binary. By adding multib=
oot header to the binary I am able to do that. <br>
<br>Now in my application I want to access GRUB functions for e.g. grub_pri=
ntf(), so when I add this to my application and run the application hangs. =
Can anyone suggest how to access GRUB functions from my application? Is it =
possible? <br>
<br>What is the method defined in GRUB to run a custom application which us=
es grub functions? Is grub modules the way or we can go with standalone bin=
ary?<br><br>Please suggest.<br><br>Thanks,<br><br>

--e89a8ff2567cb2e2e704c14f6416--

