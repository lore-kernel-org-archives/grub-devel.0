Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1afMVP-0002OO-UW
	for mharc-grub-devel@gnu.org; Mon, 14 Mar 2016 03:01:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45015)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1afMVN-0002NH-33
	for grub-devel@gnu.org; Mon, 14 Mar 2016 03:01:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1afMVL-0002ZT-U9
	for grub-devel@gnu.org; Mon, 14 Mar 2016 03:01:29 -0400
Received: from mail-ig0-x231.google.com ([2607:f8b0:4001:c05::231]:33910)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1afMVL-0002Yh-NI
	for grub-devel@gnu.org; Mon, 14 Mar 2016 03:01:27 -0400
Received: by mail-ig0-x231.google.com with SMTP id av4so55212874igc.1
	for <grub-devel@gnu.org>; Mon, 14 Mar 2016 00:01:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to; 
	bh=VAUHaEqWK5jCtJ042LNJB4M3zrCbjEEoBLA67KC9F9Q=;
	b=hwW1u/Lw6upa1o8LbyWdPzG9DbIfUlWvOY0aZOmMt+2lfrOKb1X2KpCu+i99D+TSwI
	nmJJK3ECIJTnQ75/e7uPVhcaexamZ/9gPg68TvhOxLGvSIoC/4ksBWUyevlI+FZOECsM
	T3xL1s7WCZJE49V+1OkSKpWELfp503EERLesMQmOufkxCcJmpUdMt9ePPFw812EJnlgD
	nR6FGiuGEmGBQGkhZcjprhtaTC1RqniN/g69f9MwYrPMOeQzBaJmZkWWcDaO9DjJnZ9V
	jEXm3ygKYKreRk2280/8T+DNVYUUlB87BdnpaVdhVU2Owd1rFv9n9XTWyDm44L54RRM9
	NG5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to;
	bh=VAUHaEqWK5jCtJ042LNJB4M3zrCbjEEoBLA67KC9F9Q=;
	b=GKWUbt3C2C2HFQl3D3mWvgNDJWwLZX685yrJj/fRlFEP/eVbbPF22kqmWGQ9vA775P
	qNBPFUMdfZwxh4/KC7iHrxPMlEw2jgk77nf/o5TZ0g1NN32UsdVg8sl+jQNMeBQlb+WT
	lfD36r6hAxpJX3pzcLg8OZVWhTgKF2WjQKykLs8nEVivLSy8qoTTqyZYkwOSypA2M6pZ
	3BF70xPpwZvS+V61r7YNn0FzlmK9g8D8M87jAnUQbyp1qk7nSZqAwhpc6J1Q8TIBtMG3
	kqRe/3GOjUH0My2A8dggk5eba15FmbHUauUIAGyuKTbbkXHjdMiaEue/71L6ASNbY1lP
	0OPA==
X-Gm-Message-State: AD7BkJKg/jhdGenYG9/13eLNIKRKhxLnxdgElMbjRH509g/h8BLj8v7XGbgIi2y6fsGi9NP3O1e9qY1I8XdfDg==
MIME-Version: 1.0
X-Received: by 10.50.79.167 with SMTP id k7mr15222087igx.27.1457938886309;
	Mon, 14 Mar 2016 00:01:26 -0700 (PDT)
Received: by 10.107.164.38 with HTTP; Mon, 14 Mar 2016 00:01:26 -0700 (PDT)
In-Reply-To: <56E518E9.3010304@gmail.com>
References: <56e50bb23d7a8_5d6aabd33094490@ss1435.mail>
	<56E518E9.3010304@gmail.com>
Date: Mon, 14 Mar 2016 10:01:26 +0300
Message-ID: <CAA91j0UnEHFEBPVwXjsynhBSrwBRUyzX9NRSqETVpu+VnQuw=A@mail.gmail.com>
Subject: Re: Unreachable code in mkimagexx (Fwd: New Defects reported by
	Coverity Scan for GRUB)
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c05::231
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
X-List-Received-Date: Mon, 14 Mar 2016 07:01:30 -0000

On Sun, Mar 13, 2016 at 10:38 AM, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>
> We probably need to #ifdef this section for MKIMAGE_ELF64 case only, it
> makes no sense to compile it for 32 bit target.
>

Hmm ... why translate_relocation_pe, translate_relocation_raw and
classify_raw_reloc are not target size specific in the first place?
They take Elf_Addr parameters so cannot work for both 32 and 64 bit
targets at the same time.




> ________________________________________________________________________________________________________
> *** CID 158599:    (DEADCODE)
> /util/grub-mkimagexx.c: 1317 in translate_relocation_pe()
> 1311              break;
> 1312            }
> 1313           break;
> 1314         case EM_AARCH64:
> 1315           switch (ELF_R_TYPE (info))
> 1316            {
>>>>     CID 158599:    (DEADCODE)
>>>>     Execution cannot reach this statement: "case 257U:".
> 1317            case R_AARCH64_ABS64:
> 1318              {
> 1319                ctx->current_address
> 1320                  = add_fixup_entry (&ctx->lst,
> 1321                                     GRUB_PE32_REL_BASED_DIR64,
> 1322                                     addr, 0, ctx->current_address,
> /util/grub-mkimagexx.c: 1331 in translate_relocation_pe()
> 1325              break;
> 1326              /* Relative relocations do not require fixup entries. */
> 1327            case R_AARCH64_CALL26:
> 1328            case R_AARCH64_JUMP26:
> 1329              break;
> 1330              /* Page-relative relocations do not require fixup entries. */
>>>>     CID 158599:    (DEADCODE)
>>>>     Execution cannot reach this statement: "case 275U:".
> 1331            case R_AARCH64_ADR_PREL_PG_HI21:
> 1332              /* We page-align the whole kernel, so no need
> 1333                 for fixup entries.
> 1334              */
> 1335            case R_AARCH64_ADD_ABS_LO12_NC:
> 1336            case R_AARCH64_LDST64_ABS_LO12_NC:
> /util/grub-mkimagexx.c: 1335 in translate_relocation_pe()
> 1329              break;
> 1330              /* Page-relative relocations do not require fixup entries. */
> 1331            case R_AARCH64_ADR_PREL_PG_HI21:
> 1332              /* We page-align the whole kernel, so no need
> 1333                 for fixup entries.
> 1334              */
>>>>     CID 158599:    (DEADCODE)
>>>>     Execution cannot reach this statement: "case 277U:".
> 1335            case R_AARCH64_ADD_ABS_LO12_NC:
> 1336            case R_AARCH64_LDST64_ABS_LO12_NC:
> 1337              break;
> 1338
> 1339            default:
> 1340              grub_util_error (_("relocation 0x%x is not implemented yet"),
> /util/grub-mkimagexx.c: 1328 in translate_relocation_pe()
> 1322                                     addr, 0, ctx->current_address,
> 1323                                     image_target);
> 1324              }
> 1325              break;
> 1326              /* Relative relocations do not require fixup entries. */
> 1327            case R_AARCH64_CALL26:
>>>>     CID 158599:    (DEADCODE)
>>>>     Execution cannot reach this statement: "case 282U:".
> 1328            case R_AARCH64_JUMP26:
> 1329              break;
> 1330              /* Page-relative relocations do not require fixup entries. */
> 1331            case R_AARCH64_ADR_PREL_PG_HI21:
> 1332              /* We page-align the whole kernel, so no need
> 1333                 for fixup entries.
> /util/grub-mkimagexx.c: 1327 in translate_relocation_pe()
> 1321                                     GRUB_PE32_REL_BASED_DIR64,
> 1322                                     addr, 0, ctx->current_address,
> 1323                                     image_target);
> 1324              }
> 1325              break;
> 1326              /* Relative relocations do not require fixup entries. */
>>>>     CID 158599:    (DEADCODE)
>>>>     Execution cannot reach this statement: "case 283U:".
> 1327            case R_AARCH64_CALL26:
> 1328            case R_AARCH64_JUMP26:
> 1329              break;
> 1330              /* Page-relative relocations do not require fixup entries. */
> 1331            case R_AARCH64_ADR_PREL_PG_HI21:
> 1332              /* We page-align the whole kernel, so no need
> /util/grub-mkimagexx.c: 1336 in translate_relocation_pe()
> 1330              /* Page-relative relocations do not require fixup entries. */
> 1331            case R_AARCH64_ADR_PREL_PG_HI21:
> 1332              /* We page-align the whole kernel, so no need
> 1333                 for fixup entries.
> 1334              */
> 1335            case R_AARCH64_ADD_ABS_LO12_NC:
>>>>     CID 158599:    (DEADCODE)
>>>>     Execution cannot reach this statement: "case 286U:".
> 1336            case R_AARCH64_LDST64_ABS_LO12_NC:
> 1337              break;
> 1338
> 1339            default:
> 1340              grub_util_error (_("relocation 0x%x is not implemented yet"),
> 1341                               (unsigned int) ELF_R_TYPE (info));
>
>

