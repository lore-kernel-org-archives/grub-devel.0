Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bcGos-0004S8-BP
	for mharc-grub-devel@gnu.org; Tue, 23 Aug 2016 14:53:06 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52270)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1bcGon-0004Ko-4J
	for grub-devel@gnu.org; Tue, 23 Aug 2016 14:53:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1bcGoi-0002kX-69
	for grub-devel@gnu.org; Tue, 23 Aug 2016 14:53:01 -0400
Received: from mail-wm0-f42.google.com ([74.125.82.42]:37457)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1bcGoh-0002k0-W9
	for grub-devel@gnu.org; Tue, 23 Aug 2016 14:52:56 -0400
Received: by mail-wm0-f42.google.com with SMTP id i5so208641214wmg.0
	for <grub-devel@gnu.org>; Tue, 23 Aug 2016 11:52:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:from:date:message-id:subject:to;
	bh=73yklk0u6ZrHO1nPrwWz8KFnbJ3wBf632V+tpHitUN4=;
	b=SsDzQSzYobZkaIwSq52hhrEA5PlvJXxBoxOJMTZbc0I8zx/xCdy2Gq43MHvwM921Ka
	KStX9HNhsZ0sNtG5ZgOHnmCWH1jy2N0mC4/y8e4QN2jvlFk6oqqyAdN4CHXd3c8SmXqs
	tZxBv5IM0FzCAzHzs+WvtbPfj69JC1zmrq8ian49kcR5Q+8KlS886QdMEFXADWL+v56i
	6ehFM0iWpO98i0n7x4DxXz/5dA0zO5i6j2mIlPqfQOgW6zlerPiS8PWrTUuSfnacU6cV
	OQXqLkIQGlBSGEqP5LVQXhK7Y1rtlHJC1t5qdCQxW0Gd5vi95JV/U2jq6VV07i887gQM
	nRoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=73yklk0u6ZrHO1nPrwWz8KFnbJ3wBf632V+tpHitUN4=;
	b=PXHPvJYJuyAzFv1BQjBhFd/pAkAwDLBeJ+Y0dpRARCc2gA6G6FXPB2sq4iiP+jub1N
	gTNs0c6dIkbkdbRNhm6Z0fC1qX9voZoMD2Gvf/igYKpmb/qep9tPCnD9ho0vXbZPajnV
	BrHnQdTyNsXIaxJsNaqWW191sa/iY8+v/qaxFS6SUFDwdXZlyW8qS23zPgi5Cj9iGfnb
	nhymEZRJJq7xqKaBHgu0q3BdzeZ9RwzOHi2X2D0W5wrAgq92WIbxcMkj2BwgZbTXdKd2
	i3sGmHa92YRaWx2K6r8M4DP5CR6UNyLUdTKexXCnVTd/MQJtrUDq1+KZWXuhpYE1U5QE
	tLFA==
X-Gm-Message-State: AEkoout0DaxLlTWu2Nri6crC41SvGKGPcqkLxpTsndMh9jaYcBrxAo4Z9xoH4SP1TVABeai4JdrfLCYjOvrE4g==
X-Received: by 10.28.203.136 with SMTP id b130mr22724272wmg.13.1471978314840; 
	Tue, 23 Aug 2016 11:51:54 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.28.238.198 with HTTP; Tue, 23 Aug 2016 11:51:54 -0700 (PDT)
From: Michael Zimmermann <sigmaepsilon92@gmail.com>
Date: Tue, 23 Aug 2016 20:51:54 +0200
Message-ID: <CAN9vWDLM7pSmijHAFpgAZRGOVX3BdhESRnrWvx80Btt3teuOEA@mail.gmail.com>
Subject: safety of save_env
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=94eb2c1309d692c1d4053ac1a892
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.82.42
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 23 Aug 2016 18:53:05 -0000

--94eb2c1309d692c1d4053ac1a892
Content-Type: text/plain; charset=UTF-8

Hi,

how safe is the usage of save_env? I'm considering writing like 100MB to a
loop file using the technique used by this command.

Thanks
Michael

--94eb2c1309d692c1d4053ac1a892
Content-Type: text/html; charset=UTF-8

<div dir="ltr">Hi,<div><br></div><div>how safe is the usage of save_env? I&#39;m considering writing like 100MB to a loop file using the technique used by this command.</div><div><br></div><div>Thanks<br>Michael</div></div>

--94eb2c1309d692c1d4053ac1a892--

