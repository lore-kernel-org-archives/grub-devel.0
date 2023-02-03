Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pNzpr-0004d7-NL
	for mharc-grub-devel@gnu.org; Fri, 03 Feb 2023 12:26:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bob@bob131.so>) id 1pNzWq-0001xM-JJ
 for grub-devel@gnu.org; Fri, 03 Feb 2023 12:07:12 -0500
Received: from server2.bob131.so ([128.199.153.143] helo=mail.bob131.so)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bob@bob131.so>) id 1pNzWo-0000HB-CB
 for grub-devel@gnu.org; Fri, 03 Feb 2023 12:07:12 -0500
Received: from internal.mail.bob131.so (localhost [127.0.0.1])
 by mail.bob131.so (Postfix) with ESMTP id 4DDBB3E804
 for <grub-devel@gnu.org>; Fri,  3 Feb 2023 17:07:02 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 mail.bob131.so 4DDBB3E804
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bob131.so;
 s=default; t=1675444022;
 bh=WShAL4ZzAvbFt0EX3HoZqqWpqjKHYVL0ZoAiY+exWSI=;
 h=From:To:Subject:Date:From;
 b=mykC8xLq3WKPt+hwoHM/ZDzESXFQNrtWSy5329lslgu1FEOeWarQhIvd1b3OxGCLm
 lc8/JGUsUm49U++5khPwEuPY8QROuFr7XFcBsqGf+7VHyjvvxzmDwlLat+XE5kF+VE
 9sIZAVSM/oEn94AoUWgLp6ze+yeYFLzpWRgZbocqZapojCvgc0EmyNZncXfV6LgDQR
 umSz8WtLHsKGT7+lUCddTWIP0cbwu7XSptRSOxSm74w62NQv3t4+2998wXIae7mQ7u
 T9sMBZVoGiHo1UmFt4pJx5RSzxUVlklC/sPu+49JY+4NeVE2Rw4nykrle7z1zpGa1a
 4xqAodDbY6Vlg==
From: George Barrett <bob@bob131.so>
To: grub-devel@gnu.org
Subject: Question re correctness of module license check
Date: Sat, 04 Feb 2023 02:57:53 +1100
Message-ID: <-zojt/j-yt&0z68c5/phrphz9ia26t/4wk.588flsn360g41m01h@mail.bob131.so>
MIME-Version: 1.0
Content-Type: text/plain
Received-SPF: pass client-ip=128.199.153.143; envelope-from=bob@bob131.so;
 helo=mail.bob131.so
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 03 Feb 2023 12:26:49 -0500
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
X-List-Received-Date: Fri, 03 Feb 2023 17:07:12 -0000


The module loader contains the following check:[1]

    /* Me, Vladimir Serbinenko, hereby I add this module check as per new
       GNU module policy. Note that this license check is informative only.
       Modules have to be licensed under GPLv3 or GPLv3+ (optionally
       multi-licensed under other licences as well) independently of the
       presence of this check and solely by linking (module loading in GRUB
       constitutes linking) and GRUB core being licensed under GPLv3+.
       Be sure to understand your license obligations.
    */
    static grub_err_t
    grub_dl_check_license (grub_dl_t mod, Elf_Ehdr *e)
    {
      Elf_Shdr *s = grub_dl_find_section (e, ".module_license");

      if (s == NULL)
        return grub_error (GRUB_ERR_BAD_MODULE,
    		       "no license section in module %.63s", mod->name);

      if (grub_strcmp ((char *) e + s->sh_offset, "LICENSE=GPLv3") == 0
          || grub_strcmp ((char *) e + s->sh_offset, "LICENSE=GPLv3+") == 0
          || grub_strcmp ((char *) e + s->sh_offset, "LICENSE=GPLv2+") == 0)
        return GRUB_ERR_NONE;

      return grub_error (GRUB_ERR_BAD_MODULE,
    		     "incompatible license in module %.63s: %.63s", mod->name,
    		     (char *) e + s->sh_offset);
    }

IANAL, but my understanding is that GRUB's license is complied with when
the loaded module is covered by a license that can be "subsumed"[2] by
the GPLv3 (or that can subsume the GPLv3, like a future GPLv4).  As
noted by [2], this includes Apache, MPL, etc.

As for the "GNU module policy", I could not find what this references:
 - The commit introducing the check doesn't mention what this policy is,
   where it comes from or where it was discussed.[3]
 - Neither does the mailing list thread in which the GRUB change was
   discussed.[4]
 - Looking up variations of "GNU module licensing policy" didn't reveal
   any clues either (only [5], which seems to further support the notion
   that licenses other than GPL might be acceptable).

From the above, it is my conclusion that
 (a) usage of other compatible licenses for modules is legally
     permissible, contrary to the suggestion of the quoted comment; and
 (b) any such GNU policy mandating modules be GPL licensed is either
     disused to the point of obscurity or never truly existed in the
     first place (i.e. was the result of some ad-hoc process or
     misunderstanding, etc, rather than some officially promulgated and
     promoted policy.  I don't intend to insinuate deliberate
     untruthfulness).

Is this fair/accurate?  If so, can the check be relaxed to accept
compatible licenses and the comment clarified?

[1]: https://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/kern/dl.c?id=65bc45963014773e2062ccc63ff34a089d2e352e#n451
[2]: https://www.gnu.org/licenses/license-compatibility.html#combining
[3]: https://git.savannah.gnu.org/cgit/grub.git/commit/?id=e745cf0ca64f94fa072d777cde8186aca2b78c1f
[4]: https://lists.gnu.org/archive/html/grub-devel/2011-04/msg00089.html
[5]: https://www.gnu.org/licenses/gpl-faq.en.html#GPLModuleLicense

