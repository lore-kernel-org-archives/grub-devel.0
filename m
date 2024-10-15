Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 75DECD21690
	for <grub-devel@archiver.kernel.org>; Tue, 15 Oct 2024 12:40:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t0gpa-00080l-Lw; Tue, 15 Oct 2024 08:39:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <g@hilt.fr>) id 1t0br1-0002n8-Ay
 for grub-devel@gnu.org; Tue, 15 Oct 2024 03:20:27 -0400
Received: from mail.shadowprojects.fr ([87.98.131.18])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <g@hilt.fr>) id 1t0bqw-0002Bk-Ia
 for grub-devel@gnu.org; Tue, 15 Oct 2024 03:20:24 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=hilt.fr; s=mail;
 t=1728976817; bh=/pBm5M9JerrBTTLvfi1VE0niU5tdp4Zw/J4Favw4lJA=;
 h=Date:From:To:Subject:From;
 b=XXwethD2KCe6CBxurVZ4wimuJIbxf7gS4n0A87ZRpIu7DzFK49govLrT3mvs1DLoQ
 sbQKD/N9Vbg5cDb/RnKS7d6zMxpKXcdvOSj8QUjzsArZNWmkk8zx/WuR/66R5ji0UK
 F8N5AbBX3m9qZ+CavwnMC4AohkV/Fk7OSgJCdyEA=
Received: by mail.shadowprojects.fr (Postfix, from userid 124)
 id 30E421F41B3; Tue, 15 Oct 2024 09:20:17 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=hilt.fr; s=mail;
 t=1728976816; bh=/pBm5M9JerrBTTLvfi1VE0niU5tdp4Zw/J4Favw4lJA=;
 h=Date:From:To:Subject:From;
 b=JehMzl3SXGOhsjK6T/4YAp/Q3OlKMQRx7qacjwAXEVAuLW/BJOLV3rXWglRODWeiF
 w57uBpk41AzuLBakOkop+VSX/W5P79dNhbMxJbl8O00d8dYIwUZxQ0jWFFcEu51U/C
 1I+sK/9AKqZZN9g+DV3+unz/FWU66d6LToQ9U0SY=
Received: from webmail.hilt.fr (localhost [127.0.0.1])
 by mail.shadowprojects.fr (Postfix) with ESMTP id C03B01F40CB
 for <grub-devel@gnu.org>; Tue, 15 Oct 2024 09:20:16 +0200 (CEST)
MIME-Version: 1.0
Date: Tue, 15 Oct 2024 09:20:16 +0200
To: grub-devel@gnu.org
Subject: [grub-mkconfig] Unable to modify current generating grub.cfg
Message-ID: <5468bb486bf94a76138f82b57d12aec5@hilt.fr>
Content-Type: multipart/mixed;
 boundary="=_84ee55cdc713b7a72c7b8f3adbdb9dfc"
X-Virus-Scanned: clamav-milter 0.103.12 at rendez-vous.shadowprojects.fr
X-Virus-Status: Clean
Received-SPF: pass client-ip=87.98.131.18; envelope-from=g@hilt.fr;
 helo=mail.shadowprojects.fr
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 15 Oct 2024 08:39:15 -0400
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
From: Guillaume Hilt via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Guillaume Hilt <g@hilt.fr>
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--=_84ee55cdc713b7a72c7b8f3adbdb9dfc
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=US-ASCII;
 format=flowed

Hello,

Since our bug was closed and we were asked to submit it here to 
upstream, here we are :
https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/2052381

When you want to "alterate" current generating grub.cfg.new in 
/etc/grub.d/* scripts, you cant sed -i in /boot/grub/grub.cfg.new due to 
the used method for generating grub.cfg.new 'exec redirection'

I propose a more 'common' method, wich permit, for example, alterating 
grub.cfg.new content, generated from /etc/grub.d/30_linux, in a 
/etc/grub.d/90_custom script.

Diff file :

19a20,22
> # [grub-mkconfig] Problem with generation method in grub-mkconfig
> # Patch submitted to bug-grub@gnu.org
> 
39c42
< grub_cfg=""
---
> grub_cfg="/boot/grub/grub.cfg"
271a275
> NEW_GRUBCFG="${grub_cfg}.new"
273c277
< rm -f "${grub_cfg}.new"
---
> rm -f "${NEW_GRUBCFG}"
275c279
< exec > "${grub_cfg}.new"
---
> printf "" > "${NEW_GRUBCFG}"
281,282c285
< cat << EOF
< #
---
> DISCLAIMER="#
288c291,292
< EOF
---
> "
> printf "%s\n" "${DISCLAIMER}" >> "${NEW_GRUBCFG}"
299,302c303,309
< echo
< echo "### BEGIN $i ###"
< "$i"
< echo "### END $i ###"
---
> echo "" >> "${NEW_GRUBCFG}"
> echo "### BEGIN $i ###" >> "${NEW_GRUBCFG}"
> if ! "$i" >> "${NEW_GRUBCFG}";then
> echo "[ERROR] '$i' failed !" >&2
> exit 99
> fi
> echo "### END $i ###" >> "${NEW_GRUBCFG}"
308,311d314
< if [ "x${grub_cfg}" != "x" ] && ! grep "^password" ${grub_cfg}.new 
 >/dev/null; then
< chmod 444 ${grub_cfg}.new || true
< fi
<
318c321
< %s file attached." "${grub_cfg}.new" >&2
---
> %s file attached." "${NEW_GRUBCFG}" >&2

See the attached patch.

Regards,

-- 
Guillaume Hilt
--=_84ee55cdc713b7a72c7b8f3adbdb9dfc
Content-Transfer-Encoding: base64
Content-Type: text/x-diff;
 name=grub-mkconfig.patch
Content-Disposition: attachment;
 filename=grub-mkconfig.patch;
 size=1771

ZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1ta2NvbmZpZy5pbiBiL3V0aWwvZ3J1Yi1ta2NvbmZpZy5p
bgppbmRleCAzMmM0ODBkYWUuLmJkYWJiN2EwZCAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLW1rY29u
ZmlnLmluCisrKyBiL3V0aWwvZ3J1Yi1ta2NvbmZpZy5pbgpAQCAtMjU3LDIzICsyNTcsMjQgQEAg
ZXhwb3J0IEdSVUJfREVGQVVMVCBcCiAgIEdSVUJfT1NfUFJPQkVSX1NLSVBfTElTVCBcCiAgIEdS
VUJfRElTQUJMRV9TVUJNRU5VCiAKK05FV19HUlVCQ0ZHPSIke2dydWJfY2ZnfS5uZXciCiBpZiB0
ZXN0ICJ4JHtncnViX2NmZ30iICE9ICJ4IjsgdGhlbgotICBybSAtZiAiJHtncnViX2NmZ30ubmV3
IgorICBybSAtZiAiJHtORVdfR1JVQkNGR30iCiAgIG9sZHVtYXNrPSQodW1hc2spOyB1bWFzayAw
NzcKLSAgZXhlYyA+ICIke2dydWJfY2ZnfS5uZXciCisgIHByaW50ZiAiIiA+ICIke05FV19HUlVC
Q0ZHfSIKICAgdW1hc2sgJG9sZHVtYXNrCiBmaQogZ2V0dGV4dCAiR2VuZXJhdGluZyBncnViIGNv
bmZpZ3VyYXRpb24gZmlsZSAuLi4iID4mMgogZWNobyA+JjIKIAotY2F0IDw8IEVPRgotIworRElT
Q0xBSU1FUj0iIwogIyBETyBOT1QgRURJVCBUSElTIEZJTEUKICMKICMgSXQgaXMgYXV0b21hdGlj
YWxseSBnZW5lcmF0ZWQgYnkgJHNlbGYgdXNpbmcgdGVtcGxhdGVzCiAjIGZyb20gJHtncnViX21r
Y29uZmlnX2Rpcn0gYW5kIHNldHRpbmdzIGZyb20gJHtzeXNjb25mZGlyfS9kZWZhdWx0L2dydWIK
ICMKLUVPRgorIgorcHJpbnRmICIlc1xuIiAiJHtESVNDTEFJTUVSfSIgPj4gIiR7TkVXX0dSVUJD
Rkd9IgogCiAKIGZvciBpIGluICIke2dydWJfbWtjb25maWdfZGlyfSIvKiA7IGRvCkBAIC0yODQs
MTAgKzI4NSwxMyBAQCBmb3IgaSBpbiAiJHtncnViX21rY29uZmlnX2Rpcn0iLyogOyBkbwogICAg
ICovXCMqXCMpIDs7CiAgICAgKikKICAgICAgIGlmIGdydWJfZmlsZV9pc19ub3RfZ2FyYmFnZSAi
JGkiICYmIHRlc3QgLXggIiRpIiA7IHRoZW4KLSAgICAgICAgZWNobwotICAgICAgICBlY2hvICIj
IyMgQkVHSU4gJGkgIyMjIgotICAgICAgICAiJGkiCi0gICAgICAgIGVjaG8gIiMjIyBFTkQgJGkg
IyMjIgorICAgICAgICBlY2hvICIiICAgICAgICAgICAgICAgICA+PiAiJHtORVdfR1JVQkNGR30i
CisgICAgICAgIGVjaG8gIiMjIyBCRUdJTiAkaSAjIyMiID4+ICIke05FV19HUlVCQ0ZHfSIKKyAg
ICAgICAgaWYgISAiJGkiICAgICAgICAgICAgICAgPj4gIiR7TkVXX0dSVUJDRkd9Ijt0aGVuCisg
ICAgICAgICAgZWNobyAiW0VSUk9SXSAnJGknIGZhaWxlZCAhIiA+JjIKKyAgICAgICAgICBleGl0
IDk5CisgICAgICAgIGZpCisgICAgICAgIGVjaG8gIiMjIyBFTkQgJGkgIyMjIiAgID4+ICIke05F
V19HUlVCQ0ZHfSIKICAgICAgIGZpCiAgICAgOzsKICAgZXNhYwpAQCAtMjk5LDcgKzMwMyw3IEBA
IGlmIHRlc3QgIngke2dydWJfY2ZnfSIgIT0gIngiIDsgdGhlbgogICAgIGdldHRleHRfcHJpbnRm
ICJTeW50YXggZXJyb3JzIGFyZSBkZXRlY3RlZCBpbiBnZW5lcmF0ZWQgR1JVQiBjb25maWcgZmls
ZS4KIEVuc3VyZSB0aGF0IHRoZXJlIGFyZSBubyBlcnJvcnMgaW4gL2V0Yy9kZWZhdWx0L2dydWIK
IGFuZCAvZXRjL2dydWIuZC8qIGZpbGVzIG9yIHBsZWFzZSBmaWxlIGEgYnVnIHJlcG9ydCB3aXRo
Ci0lcyBmaWxlIGF0dGFjaGVkLiIgIiR7Z3J1Yl9jZmd9Lm5ldyIgPiYyCislcyBmaWxlIGF0dGFj
aGVkLiIgIiR7TkVXX0dSVUJDRkd9IiA+JjIKICAgICBlY2hvID4mMgogICAgIGV4aXQgMQogICBl
bHNlCg==
--=_84ee55cdc713b7a72c7b8f3adbdb9dfc
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--=_84ee55cdc713b7a72c7b8f3adbdb9dfc--

