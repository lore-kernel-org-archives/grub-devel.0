Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k0Rvr-0006Do-IU
	for mharc-grub-devel@gnu.org; Tue, 28 Jul 2020 11:54:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55640)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jason@jasonlocascio.com>)
 id 1k0Rvq-0006BQ-Em
 for grub-devel@gnu.org; Tue, 28 Jul 2020 11:54:22 -0400
Received: from sender4-of-o53.zoho.com ([136.143.188.53]:21334)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <jason@jasonlocascio.com>)
 id 1k0Rvo-00070F-M9
 for grub-devel@gnu.org; Tue, 28 Jul 2020 11:54:22 -0400
ARC-Seal: i=1; a=rsa-sha256; t=1595951655; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=SNMn5fCL6Bo+X1xLUB7swrskvbO17Naxu7aOIbAyWiJS9ZwH9FhrNjXTK4rmcF4gSZISY9pH/FM/hI0wielx3JbkTvr2/jvge/k8DtPjaQT3ujp4b4TaRgOv0nllNfvd2r5SGtS9LvUQuGixwg0QMpZxaNHwHVX+/GwfrgHBJJA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1595951655;
 h=Content-Type:Date:From:MIME-Version:Message-ID:Reply-To:Subject:To; 
 bh=G+RLfCJ6+VWCBq+UCerdY+XF01T+7bRFdE+xJXlkcPU=; 
 b=iF22zy1wpj3z/tXnFLOdMZKgDcvbH034VYUI3J4iQdCDR4O+sUkU2U4RykoTe04PytMJzPIBg+gYMypeHRJ0gQsqJvLjLgINcvSbrKqB6PTD9qejSV2sqj4MUMHjx4ywPZ/hJlsCEx8+3grM5lbaGwtvpHMUy6npIWydi5t/9ZI=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=jasonlocascio.com;
 spf=pass  smtp.mailfrom=jason@jasonlocascio.com;
 dmarc=pass header.from=<jason@jasonlocascio.com>
 header.from=<jason@jasonlocascio.com>
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1595951655; 
 s=zoho; d=jasonlocascio.com; i=jason@jasonlocascio.com;
 h=Message-ID:Subject:From:Reply-To:To:Date:Content-Type:MIME-Version;
 bh=G+RLfCJ6+VWCBq+UCerdY+XF01T+7bRFdE+xJXlkcPU=;
 b=Shq6ljf9Yel3XuMAxcdT+Gt3nnoIHxYXHjQxzuZyAMN97O0QLVdzLuh3MPSTun4N
 OdTbxQEy/vzLNVNKds9WMxiJu6Ed0luNREy049ht9HE+Kw3vlRAlNFlfXkpbbPI5wSp
 dwzOATk16q6YrzQI4KBrrR/5I0BUILFKqv7RLoW0=
Received: from jason-HP-ProBook-650-G1
 (cpc151185-smal19-2-0-cust98.19-1.cable.virginm.net [92.236.234.99]) by
 mx.zohomail.com with SMTPS id 1595951652256777.0780749168889;
 Tue, 28 Jul 2020 08:54:12 -0700 (PDT)
Message-ID: <37b73fb4fab0fb589fcc01904290db6eebf00c50.camel@jasonlocascio.com>
Subject: Ugly password prompt with whole-disk-encryption
From: Jason LoCascio <jason@jasonlocascio.com>
Reply-To: jason@jasonlocascio.com
To: grub-devel@gnu.org
Date: Tue, 28 Jul 2020 16:54:08 +0100
Content-Type: multipart/mixed; boundary="=-jGbjg/CWvVNPNESFczwM"
User-Agent: Evolution 3.36.3-0ubuntu1 
MIME-Version: 1.0
X-Zoho-Virus-Status: 1
X-ZohoMailClient: External
Received-SPF: pass client-ip=136.143.188.53;
 envelope-from=jason@jasonlocascio.com; helo=sender4-of-o53.zoho.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/07/28 11:54:16
X-ACL-Warn: Detected OS   = Linux 3.11 and newer [fuzzy]
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 28 Jul 2020 15:54:22 -0000


--=-jGbjg/CWvVNPNESFczwM
Content-Type: text/plain; charset="ISO-8859-15"
Content-Transfer-Encoding: 7bit

Following the guide here : 
https://cryptsetup-team.pages.debian.net/cryptsetup/encrypted-boot.html
 

I have successfully setup a fully encrypted disk, including the
instructions to set things up so the disk password is only prompted for
once.

However, this seems to mean that when the machine starts, and GRUB
runs, the code in luks.c runs with :

  grub_printf_ (N_("Enter passphrase for %s%s%s (%s): "), source->name,
	       source->partition ? "," : "", tmp ? : "",
	       dev->uuid);

which then shows the really ugly 1970s-style text (attached pic).

Could this be somehow tweaked to deliver the same interface that you
get when the /boot partition is NOT encrypted, and you get a nice
themed GUI prompt ?



--=-jGbjg/CWvVNPNESFczwM
Content-Type: image/png; name="image.png"
Content-Disposition: attachment; filename="image.png"
Content-Transfer-Encoding: base64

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
p+ywey67+Kfciz0hAAEIQAACEIAABCAAAQhAAAIQgAAEIAABCEAAAhCAAAQgAAEIQAACEIAABCAA
AQhAAAIQgAAEIAABCEAAAhCAAAQgAAEIQAACEIAABCAAAQhAAAIQgAAEIAABCEAAAhCAAAQgAAEI
QAACEIAABCAAAQhAAAIQgAAEIAABCEAAAhCAAAQgAAEIQAACEIAABCAAAQhAAAIQgAAEIAABCEAA
AhCAAAQgAAEIQAACEIAABCAAAQhAAAIQgAAEIAABCEAAAhCAAAQgAAEIQAACEIAABCAAAQhAAAIQ
gAAEIAABCEAAAhCAAAQgAAEIQAACEIAABCAAAQhAAAIQgAAEIAABCEAAAhCAAAQgAAEIQAACEIAA
BCAAAQhAAAIQgAAEIAABCEAAAhCAAAQgAAEIQAACEIAABCAAAQhAAAIQgAAEIAABCEAAAhCAAAQg
AAEIQAACEIAABCAAAQhAAAIQgAAEIAABCEAAAhCAAAQgAAEIQAACEIAABCAAAQhAAAIQgAAEIAAB
CEAAAhCAAAQgAAEIQAACEIAABCAAAQhAAAIQgAAEIAABCEAAAhCAAAQgAAEIQAACEIAABCAAAQhA
AAIQgAAEIAABCEAAAhCAAAQgAAEIQAACEIAABCAAAQhAAAIQgAAEIAABCEAAAhCAAAQgAAEIQAAC
EIAABCAAAQhAAAIQgAAEIAABCEAAAhCAAAQgAAEIQAACEIAABCAAAQhAAAIQgAAEIAABCEAAAhCA
AAQgAAEIQAACEIAABCAAAQhAAAIQgAAEIAABCEAAAhCAAAQgAAEIQAACEIAABCAAAQhAAAIQgAAE
IAABCEAAAhCAAAQgAAEIQAACEIAABCAAAQhAAAIQgAAEIAABCEAAAhCAAAQgAAEIQAACEIAABCAA
AQhAAAIQgAAEIAABCEAAAhCAAAQgAAEIQAACEIAABCAAAQhAAAIQgAAEIAABCEAAAhCAAAQgAAEI
QAACEIAABCAAAQhAAAIQgAAEIAABCEDg2wj8B7fh9gCaYVNMAAAAAElFTkSuQmCC


--=-jGbjg/CWvVNPNESFczwM--


