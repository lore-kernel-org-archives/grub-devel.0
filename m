Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Sml2o-0001WF-MP
	for mharc-grub-devel@gnu.org; Thu, 05 Jul 2012 08:20:26 -0400
Received: from eggs.gnu.org ([208.118.235.92]:38123)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <yannubuntu@gmail.com>) id 1Sml2h-0001W4-Jl
	for grub-devel@gnu.org; Thu, 05 Jul 2012 08:20:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <yannubuntu@gmail.com>) id 1Sml2b-0003SD-Gv
	for grub-devel@gnu.org; Thu, 05 Jul 2012 08:20:19 -0400
Received: from mail-gg0-f169.google.com ([209.85.161.169]:39257)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <yannubuntu@gmail.com>)
	id 1Sml2L-0003B3-QZ; Thu, 05 Jul 2012 08:19:57 -0400
Received: by ggm4 with SMTP id 4so8557736ggm.0
	for <multiple recipients>; Thu, 05 Jul 2012 05:19:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:cc:content-type;
	bh=qXnx1kiVGzxu7NyZyUNBjSYiBPljcrp2oDUlhS49Gow=;
	b=HJ6kJrvg8nS8hVEpHjVTpEAknFamwy9wKbdplCTs+kkQ50/b1ns6roW4kV7lPRsuPu
	VIvvZckSDQRpjJsHuwDD3Rd4X/MhOK/b87rCzeKpy9RUh7zxF4ySbuTr6UTSQYuV61IM
	HorhfCe49wll6ZinUV5SgM++PVQKtgWdgLn003kuSk8MsGQdI7JJTgyMQW/cFp62/uHF
	nImHQyM+K1VLmjw3eBgGUpyclOqFVdDcknK0JWJHE7s09l0nG8MGZVDsE9j5A7BSZwwy
	BGuhir/Il98J06K7f3GmgiS1dZkQiiXRI9OmwxuXkOb9tFcaZQ6WssY9Bs2FEcxXY0WL
	p3RA==
MIME-Version: 1.0
Received: by 10.50.87.227 with SMTP id bb3mr13813125igb.57.1341490794206; Thu,
	05 Jul 2012 05:19:54 -0700 (PDT)
Received: by 10.64.28.132 with HTTP; Thu, 5 Jul 2012 05:19:54 -0700 (PDT)
Date: Thu, 5 Jul 2012 14:19:54 +0200
Message-ID: <CAHCtW1jd5CcadEgOk-8Coz=UOgEQj0RSsyw0kMyxSWtmcE5bCQ@mail.gmail.com>
Subject: --recheck option
From: "yannubuntu@gmail.com" <yannubuntu@gmail.com>
To: help-grub@gnu.org
Content-Type: multipart/alternative; boundary=e89a8f3ba4d34216a704c4142ad5
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.161.169
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Thu, 05 Jul 2012 12:20:25 -0000

--e89a8f3ba4d34216a704c4142ad5
Content-Type: text/plain; charset=ISO-8859-1

Dear GRUB devs/helpers,

A) Which are the situations where the --recheck option of grub-install must
NOT be used? why grub-install wouldn't systematically probe a device map by
default?

B) Some people recommend to use "grub-install /dev/sdX && grub-install
--recheck /dev/sdX", do you think it is correct/useful?

Regards
Yann

--e89a8f3ba4d34216a704c4142ad5
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Dear GRUB devs/helpers,<br><br>A) Which are the situations where the --rech=
eck option of grub-install must NOT be used? why grub-install wouldn&#39;t =
systematically probe a device map by default?<br><br>B) Some people recomme=
nd to use &quot;grub-install /dev/sdX &amp;&amp; grub-install --recheck /de=
v/sdX&quot;, do you think it is correct/useful?<br>
<br>Regards<br>Yann<br><br><br><br><br>

--e89a8f3ba4d34216a704c4142ad5--

