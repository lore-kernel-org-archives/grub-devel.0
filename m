Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1najvQ-0006Gh-3P
	for mharc-grub-devel@gnu.org; Sat, 02 Apr 2022 16:00:44 -0400
Received: from eggs.gnu.org ([209.51.188.92]:44330)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1najvL-0006GB-5D
 for grub-devel@gnu.org; Sat, 02 Apr 2022 16:00:40 -0400
Received: from mail-0201.mail-europe.com ([51.77.79.158]:50422)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1najvI-0000yp-4V
 for grub-devel@gnu.org; Sat, 02 Apr 2022 16:00:38 -0400
Date: Sat, 02 Apr 2022 20:00:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fomin.one;
 s=protonmail; t=1648929627;
 bh=vDBPp7WF30bGvcTG0BLDlGFuOsj3VdzzDA6kTvC57tI=;
 h=Date:To:From:Reply-To:Subject:Message-ID:From:To:Cc:Date:Subject:
 Reply-To:Feedback-ID:Message-ID;
 b=l/eIQOpHObmQU6hNTDy6rsn5bdvDmFMo+RpEYT8k1qJk518IV6HEaN8rSoVfJP/SN
 TMdQyPBw4Hc+/XBd6NfQxa//mVZKNQooD8wiJ5zqNHQ1OWhTE0Sk3otvIaVu6zMPVx
 a4vpfeHvgylZ7RNDErmpbrQOPq7/1xMtLEo216qAL8wYxZs3ivlLWDjZbOUGMZzJDs
 ML+SV4ig+HE4DoCiqVMBCumQh/yUon6sgBDeDDTISP9wJB9tXjNR4zm/9uWPH5Cs04
 +LJqQSR5lHSueenl7of/yrbCEHiQO3b7ONmelV6czUcxD6Ufjek2b8Ru/K5LN64Iv8
 O0d5HYYGTvnUA==
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
From: Maxim Fomin <maxim@fomin.one>
Reply-To: Maxim Fomin <maxim@fomin.one>
Subject: [PATCH v2 0/1] plainmount: Support plain encryption mode.
Message-ID: <Q2wRNrDL80pyd-EMc4J3GdzcMw7Onb227wCvkvFNa34qAk5MA97cE0PVBmLOK1EVCFk-dM1oY_CRq6RdRUWJjqQ0nmOPXIiTi3J42j8Kyb8=@fomin.one>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=51.77.79.158; envelope-from=maxim@fomin.one;
 helo=mail-0201.mail-europe.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Sat, 02 Apr 2022 20:00:40 -0000

This patch adds support for plain encryption mode (plain dm-crypt) via
new module/command named 'plainmount'. This is the second version of the
patch send at https://lists.gnu.org/archive/html/grub-devel/2022-01/msg0017=
9.html.

The patch was significantly rewritten. Notable changes are:
1. removing UUID code - UUID path can be supported by other grub tools
(grub probe and search), thus avoiding code duplication.

2. option -p (specify password, usefull for testing) was added as an
alternative for console interactive password prompt.

3. K/M/G offset suffix support was added - previously offsets were
specified as 512 byte blocks.

4. removed grub_print_error() inside plainmount internal functions -
all errors are reported when grub command exits.

5. other minor coding changes. Error handling in cryptodisk_setkey() was
refactored in dedicated function in order to handle GPG errors uniformly.
However, the way GPG errors are handled was not changed due to reasons
mentioned in previous discussion. Option -Z (sector size) was renamed to
-S. Also, unique cryptodisk UUIDs were added.

Maxim Fomin (1):
  plainmount: Support plain encryption mode.

 docs/grub.texi              |  47 ++++
 grub-core/Makefile.core.def |   5 +
 grub-core/disk/plainmount.c | 511 ++++++++++++++++++++++++++++++++++++
 3 files changed, 563 insertions(+)
 create mode 100644 grub-core/disk/plainmount.c

--
2.35.1

